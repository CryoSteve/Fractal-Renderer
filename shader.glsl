//This is the shader code that was used to display the fractals


#version 400
#define N 64
#define B 32
#define SS 4

uniform vec2 uResolution;
uniform float uTime;
uniform vec2 mpos;
 float uZoom = 1.3;      // how far in/out you are
 vec2 uCenter;//vec2(-1.7,0.);     // where you’re centered in fractal space
float zoom = 1;
uniform vec4 mButton;
out vec4 outColor;

/*void main()
{
    vec2 uv = gl_FragCoord.xy/uResolution;
    outColor = vec4(0.5 + 0.5*cos(uTime+uv.yxy),1.0);
}*/


float random (in vec2 st) {
    return fract(sin(dot(st.xy, vec2(12454.1,78345.2))) * 43758.5);
}

vec2 random2(in vec2 st) {
    return vec2(random(st), random(st));    
}

vec3 pal( in float t, in vec3 a, in vec3 b, in vec3 c, in vec3 d ) {//color pallete function
    return a + b*cos(6.28318 * (c*t + d));
}

float iterate(vec2 p) {//checks to see if the point is within the fractal or not

    vec2 z = vec2(0), c = p;
    float i;

    for(i=0.; i < N; i++) {
        (z) = 
        (z);
        z = mat2(z, -z.y, z.x) * z + c;
        if(dot(z, z) > B*B) break;
    }

    return i - log(log(dot(z, z)) / log(B)) / log(2.);;     
}

void main( ) {
	
	uCenter = mpos*5+vec2(-2);
	if(mButton.z == 1.){
		zoom+=uTime;
	}
	if(mButton.a == 1.){
		zoom-=uTime;
	}
    vec2 R = zoom*uResolution.xy;

    vec3 col = vec3(0);
    for(float i=0.; i < SS; i++) {

        /*vec2 uv = 1.3 * (2. * gl_FragCoord.xy + random2(R+i) - R) / R.y 
            - vec2(0.4, -0.55);*/
vec2 uv = (2.0 * gl_FragCoord.xy - R) / R.y; // normalized coords, centered at (0,0)
uv = uv * uZoom + uCenter;                   // apply zoom and offset

        uv.y = -uv.y;

        float sn = iterate(uv) / N;   

        col += pal(fract(2.*sn + 0.5), vec3(.5), vec3(0.5), 
                   vec3(1.0,1.0,1.0), vec3(.0, .10, .2));
    }

    gl_FragColor = vec4(col / SS, 1.0);
}
