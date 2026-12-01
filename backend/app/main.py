from fastapi import FastAPI, HTTPException
from app.db import get_connection

app = FastAPI()

@app.get("/skills")
def list_skills():
    with get_connection() as conn:
        rows = conn.execute(
            "SELECT id, name, category, difficulty, xp_value, measure "
            "FROM skills ORDER BY category, difficulty"
        ).fetchall()
    return rows


@app.get("/skills/{skill_id}")
def get_skill(skill_id: int):
    with get_connection() as conn:
        skill = conn.execute(
            "SELECT id, name, category, difficulty, xp_value, measure"
            "FROM skills WHERE id = %s",
            (skill_id,)
        ).fetchone

        if skill is None:
            raise HTTPException(status_code=404, detail="Skill not found")

        prereq_rows = conn.execute(
            "SELECT s.name "
            "FROM skill_prerequisites sp "
            "JOIN skills s ON s.id = sp.prerequisite_id "
            "WHERE sp.skill_id = %s",
            (skill_id,),
        ).fetchall()

    skill["prerequisites"] = [row["name"] for row in prereq_rows]
    return skill