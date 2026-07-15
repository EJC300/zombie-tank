shader_type canvas_item;

uniform float speed = 0.1;

void fragment() {
 
 vec2 offset =  floor(UV / TEXTURE_PIXEL_SIZE) *TEXTURE_PIXEL_SIZE ;
 offset.x += speed * TIME * 0.001;

 COLOR = texture(TEXTURE,offset);

}
