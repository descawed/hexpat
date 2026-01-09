#include <types/d3d.hexpat>
#include <types/ida.hexpat>

import std.mem;
import std.ptr;
import std.string;
import type.base;

using nullable<T> = std::ptr::NullablePtr<T, u32>;

bool characterListBackward in;

namespace auto sh2 {
    struct AnimRecord {
        /*if (std::mem::read_unsigned($, 4) != 0)
            AnimRecord* next: u32;
        else*/
            type::Hex<u32> next;
        /*if (std::mem::read_unsigned($, 4) != 0)
            AnimRecord* parentRecord: u32;
        else*/
            type::Hex<u32> parentRecord;
        D3DXMATRIX transform;
        D3DXVECTOR4 translationStart;
        D3DXMATRIX rotationEnd;
        D3DXVECTOR4 translationEnd;
        D3DXVECTOR4 rotationAxis;
        float rotationAngle;
        D3DXVECTOR3 rotationAxisSquared;
        D3DXVECTOR4 rotationAxisCrossTerms;
        bool isRecordPresent;
        _BYTE gapD9;
        _BYTE flagFromHeader;
        _BYTE unkDB;
        bool disabled;
        padding[3];
    };

    struct AnimSectionDescription {
        _WORD id;
        _WORD numFrames;
        __int16 unk04;
        _WORD dataOffsetCountStart;
        _WORD dataOffsetCountLast;
        _WORD unk0A;
    };

    struct Animation {
        //nullable<AnimRecord> recordList;
        AnimRecord* recordList[71]: u32; // Maria = 36, James = 41, James hhh = 71
        _DWORD *dataStart: u32;
        _DWORD *dataCursor: u32;
        _DWORD *maybeOriginalDataStart: u32;
        _DWORD *maybeOriginalDataCursor: u32;
        _DWORD dataOffsetSize;
        int animStepsElapsed;
        _DWORD frameStepsElapsed1;
        _DWORD frameStepsElapsed2;
        __int16 int16_24;
        _WORD word26;
        __int16 int16_28;
        __int16 int16_2A;
        u16 currentFrameIndex;
        u16 nextFrameIndex;
        _BYTE byte30;
        char state;
        _WORD word32;
        AnimSectionDescription *sectionDescription1: u32;
        AnimSectionDescription *sectionDescription2: u32;
        D3DXVECTOR4 vec4_3c;
        D3DXVECTOR4 vec4_4c;
        D3DXVECTOR4 rotVec4;
        _BYTE gap6c[4];
        float yRotation;
        _BYTE gap74[8];
        float float7C;
    };

    bitfield CharacterFlags {
        unk1: 7;
        bool yxzRotation: 1;
        unk2: 12;
        bool xzyRotation: 1;
        unk3: 11;
    };

    struct MaybeModelMats {
        _WORD word00;
        __int16 i16_02;
        _DWORD dword04;
        D3DXMATRIX* matArrayStart: u32;
        type::Hex<u32> matArrayEnd;
        type::Hex<u32> dword10;
    };

    struct CharaStructF4 {
        u8 unk00[40];
        float damageReceived;
        u8 unk2C[28];
        float currentHealth;
        float maxHealth;
        float currentHealthPercent;
        u8 unk54[24];
    };

    struct Character {
        float float0;
        CharacterFlags flags4;
        _DWORD dword8;
        _DWORD numMatricesIn2B0;
        __int16 typeId;
        _WORD typeCounter;
        _DWORD dword14;
        _DWORD dword18;
        D3DXVECTOR4 position;
        D3DXVECTOR4 rotation;
        D3DXVECTOR4 vec3c;
        _DWORD dword4c;
        float float50;
        _DWORD dword54;
        _DWORD dword58;
        D3DXMATRIX transform;
        nullable<AnimRecord> animRecordList;
        float floata0;
        float floata4;
        _DWORD dworda8;
        _DWORD dwordac;
        _DWORD dwordb0;
        _DWORD dwordb4;
        _DWORD dwordb8;
        float floatbc;
        _DWORD dworc0;
        float floatc4;
        float floatc8;
        D3DXVECTOR4 prevPosition;
        D3DXVECTOR4 prevRotation;
        _DWORD dwordec;
        _DWORD dwordf0;
        CharaStructF4 structf4;
        _BYTE gap160[40];
        type::Hex<u32> func188;
        _DWORD dword18c;
        if (std::mem::read_unsigned($, 4) != 0 && characterListBackward)
            Character* prev: u32;
        else
            type::Hex<u32> prev;
        if (std::mem::read_unsigned($, 4) != 0 && !characterListBackward)
            Character* next: u32;
        else
            type::Hex<u32> next;
        _DWORD equippedWeaponIndex;
        _DWORD dword19C;
        Animation animation1;
        Animation animation2;
        u8* dword2a0: u32;
        u8* modelDataBuffer1: u32;
        u8* modelDataBuffer2: u32;
        u8* modelDataBuffer3: u32;
        MaybeModelMats* modelMats: u32;
        _DWORD dword2b4;
        u8* modelDataBuffer4: u32;
        u8* animationBuffer: u32;
        u8* maybeClsBuffer: u32;
        _BYTE gap2c4[8];
    };

    struct UnkSubStruct {
        D3DXMATRIX mat00;
        D3DXVECTOR4 vec40;
        float float50;
        _DWORD dword54;
        _BYTE gap58[8];
        u8* dword60: u32;
        u32 dword64;
        u8* dword68: u32;
        _WORD word6C;
        _WORD word6E;
    };

    struct UberCharacter {
        Character *character: u32;
        _WORD charaTypeId;
        _WORD charaCounter;
        u8 numFrames;
        _BYTE gap9;
        u16 wordA;
        _WORD wordC;
        _WORD wordE;
        D3DXVECTOR4 vec10;
        D3DXVECTOR4 vec20;
        D3DXVECTOR4 vec30;
        _BYTE gap40[36];
        _DWORD animSectionSelector;
        _DWORD nextAnimSectionSelector;
        _DWORD unk6C;
        _DWORD prevAnimSectionSelector;
        _DWORD prevNextAnimSectionSelector;
        _DWORD unk78;
        _DWORD animSectionFlags;
        u8* dword80: u32;
        UnkSubStruct *dword84[numFrames]: u32;
        _DWORD unk88;
        _DWORD unk8C;
        _DWORD currentWeaponIndex;
        float unk94;
    };

    // this might be wrong, because I saw &word14 get filled with 0x2c 0xff bytes
    struct UnkStruct1DBB {
        _DWORD dword00;
        _DWORD dword04;
        _DWORD dword08;
        _DWORD dword0c;
        _WORD charaTypeId;
        _WORD charaCounter;
        _WORD word14;
        _WORD word16;
    };

    struct UnkStructV67 {
        _WORD word00;
        _WORD word02;
        float float04;
    };

    struct Model {
        bool isNoTexture;
        padding[3];
        u16 characterId;
        padding[2];
        u32 dword08;
        u32 textureOffset;
    };

    struct struct_a4_08 {
        u32 dword00;
        u8* dword04: u32;
        u8* dword08: u32;
        u8* dword0c: u32;
    };

    struct struct_a4 {
        u8* dword00: u32;
        u32 dword04;
        struct_a4_08* dword08[dword04]: u32;
    };

    struct struct_v1 {
        if (std::mem::read_unsigned($, 4) != 0)
            struct_v1* next: u32;
        else
            u32 next;
        _DWORD charaTypeId;
        u8* dword8: u32;
        u8 *pmodelC: u32;
        _DWORD dword10;
        _DWORD dword14[4];
        struct_a4* dword24: u32;
    };

    struct Resource {
        std::string::NullString* path: u32;
        s32 size;
        s32 offset;
        u32 flags;
    };

    struct WeaponInfo {
        s16 itemId;
        s16 characterId;
        Resource* animation: u32;
        Resource* model1: u32;
        Resource* model2: u32;
        Resource* kg1: u32;
    };

    struct LoadedResource {
        Resource* resource: u32;
        u8* buffer: u32;
        u32 size;
    };

    struct CharaResources {
        u8 usage;
        u8 unk01;
        s16 typeId;
        LoadedResource model;
        LoadedResource animation;
        LoadedResource kg1;
        LoadedResource maybeCls;
    };

    struct ObjectBuffers {
        u32 typeId;
        u32 unk04;
        u8* modelBuffer1: u32;
        u8* modelBuffer2: u32;
        u8* modelDataPtr: u32;
        u8* animationBuffer: u32;
        u8* clsBuffer: u32;
        u8* kg1Buffer: u32;
        u8 unk20[116];
    };

    struct CharaGraphicsResources {
        u32 objectType;
        s16 oldTypeId;
        u16 typeId;

        u32 isModelValid;
        Resource* modelResource: u32;
        u8* modelBuffer: u32;

        u32 isAnimationValid;
        Resource* animationResource: u32;
        u8* animationBuffer: u32;

        u32 isKg1Valid;
        Resource* kg1Resource: u32;
        u8* kg1Buffer: u32;

        u32 isClsValid;
        Resource* clsResource: u32;
        u8* clsBuffer: u32;
    };
}