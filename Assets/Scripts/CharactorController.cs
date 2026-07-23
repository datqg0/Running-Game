using UnityEngine;

public class CharacterController : MonoBehaviour
{
    public GameObject[] PivotforTurn; // 0 - left , 1 - mid , 2 - right
    bool CanMove = true;
    bool CanJump = true;
    int Pos = 1;
    private Animator animator;
    public float laneChangeSpeed = 12f; 
    private float targetX;
    public float JumpHeight = 5;
    private float targetY;
    private float initGround;
    public float JumpSpeed = 120;
    void Start()
    {
        animator = GetComponent<Animator>();
        targetX = transform.position.x;
        targetY = transform.position.y;
        initGround = transform.position.y;
    }
    void Update()
    {
        float h = Input.GetAxisRaw("Horizontal"); 
        float v = Input.GetAxisRaw("Vertical"); 
        if (transform.position.y>=(initGround+JumpHeight-3))
        {
            Debug.Log("Down");
            targetY = initGround;
            RoadController.speed=-20;
        }
        else if(transform.position.y>initGround)
        {
            RoadController.speed=-40;
        }
        else if(CanJump&&v!=0)
        {
            targetY = initGround+JumpHeight;
            animator.SetTrigger("Jump");
            CanJump =false;
        } 
        else if (v==0)
        {
            CanJump = true;
        }
        if (CanMove==true)
        {
            
            if (h != 0)
            {
                if (h > 0)
                {
                    Pos = Mathf.Min(2, Pos + 1);
                    //animator.SetTrigger("turnright");
                }
                else if (h < 0)
                {
                    Pos = Mathf.Max(0, Pos - 1);
                    //animator.SetTrigger("turnleft");
                }
                if (Pos == 2)
                {
                    animator.SetTrigger("turnright");
                }
                else if (Pos == 0)
                {
                    animator.SetTrigger("turnleft");
                }
                if (PivotforTurn != null && Pos < PivotforTurn.Length && PivotforTurn[Pos] != null)
                {
                   targetX = PivotforTurn[Pos].transform.position.x;
                }
                CanMove = false;
            }
        }
        else if (h == 0)
        {
            CanMove = true;
        }
        Vector3 pos = transform.position;
        pos.x = Mathf.MoveTowards(pos.x, targetX, laneChangeSpeed * Time.deltaTime);
        pos.y = Mathf.MoveTowards(pos.y, targetY, JumpSpeed * Time.deltaTime);
        transform.position = pos;
    }
}