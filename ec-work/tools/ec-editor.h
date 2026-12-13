/* VS Code only. ecc never includes this file. */
#ifdef EMCU_EDITOR
#include <stdint.h>
#define __register_isr(vector, handler) ((void)(handler))
uint32_t __int(unsigned int vector, ...);
#endif
