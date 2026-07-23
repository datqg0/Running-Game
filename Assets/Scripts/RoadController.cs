using UnityEngine;

public class RoadController : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public static float speed =-20f;
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        transform.Translate(Vector3.forward*speed*Time.deltaTime);
    }
}
