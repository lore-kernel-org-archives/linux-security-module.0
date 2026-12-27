Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406613;
	b=QB7N7Y+7nPX67H3BZEj5JgZI3XyNrg8Yu9OwYFwM/C0FnXK18SyduVzdkGdlus9fPrRb
	 HJp52Mn4D2pjkfHID0iUl+qZcswC1KfQk07HbAXN9iYRzB+KlBlGP8YEtEy9gw8+FVkzt
	 FNKaQTZ4EhOyIk+ya3kJycukFLVSl7us2Dor78rnOUvGjniJPHV2xmrvBobBT4L93TFvz
	 UJWeRmFZ5LnoK9X3CeC24nhNb1dzMD7mfXXy8Q608qZFHDMxOYK4wBJeb3vQn6NiSEFU1
	 CJ0pQYHI3xHJb57Cu+CpbnGXedE7auASbrX3v//0UOtZDRYoSXqNhglCNPW5iQNl6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406613;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvOHgfK3dBrVCCSgeeo2SZGHfv3UK1rIl/NFU21p7nk=;
	b=sXOwGUsj9Sw0cjE0Pfvr+glr+1Rsb0CLkQ/JxbtPaoh7ta4mphx00Qkd6tkQ60qaqvIc
	 xwVhMUrrDGfZniqWnJHJkWcucVWZGbUeGcTbqXtu5R4MqHoJRwmlUr99/5iiD3uj/9FUd
	 O7VOf2a+0+teQBKQmICLGHd0MTNzWOOrce4MvE7mMHD4KPuMwXj/HCGQ0FolXp5ey0N//
	 IeU61QhQyfWZL9g/JN4fiRUegYDFGHSZ84L0fGBNTqUx6LH7aFSQeERvJsRPilHxLzD7L
	 Eti4BwuYN+MgThWBeXa2cbYG0NcKclsjGwz6TujrUwo7VqGJaRc05Na9tBKl3VFmz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4FE606A32A
	for <linux-security-module@vger.kernel.org>; Sun, 27 Dec 2026 21:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4FE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865d82bfaecso3020042a34.1
        for <linux-security-module@vger.kernel.org>; Sun, 27 Dec 2026 13:23:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406612; x=1799011412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvOHgfK3dBrVCCSgeeo2SZGHfv3UK1rIl/NFU21p7nk=;
        b=EwtxRld02JTSUNZSx3Imp43QKWVr2Nc4qjf6jJj+R+LNtNVMNXk7sYXtPafTNZjkpt
         HLJlxCItQ5IOnJgcQWv2ojBWgR3xtdIRkRbkeXyQQx9l8iveY0atKyqwkDHFJhLNQsHt
         H4XxiSJ2/lmITsjyH3TZMooL4j5uTIxZjYM/PoVDrb2jyychYCiI1hRM1MObdIABg0PF
         vWl/DHF2bPy1s/j3LqRrFkOF1QAH33S09E+QThT1JuE/b0QV46awUgbFyUa+rSyctzDa
         tmQfOAY5+lR4jBCNnFJj0tdrY84NSQzdufTeRvCvymOfnfOrogEU/GnKR9KvRYMKn5Fz
         epew==
X-Forwarded-Encrypted: i=1; AL+hErGxnrlwjPIQUGeZa7CnSKN8XjzmQ4+NTuQlJ+IpV1U5uEf7SLW9pD625NZCkUgxdWd9njond4gVo/I0qDWa14LDrzfQq+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfPCDOlYggiQqCHz3obmAmtPEPRsWcmY6qr/A8J/CvnBhwE3vH
	Sd2M7mbkcSvwnwBfLJ+eXyu1LWuqsNFERnsaUv+uxAHgYuBCIYvOWkzsNEsGDh55UlXd+w==
X-Gm-Gg: AZFdTZciz5C8qdWn2fL+kb9G9BbhomgHm16fPP/MZ9r0IE1PQjLtAQSNjQHGMTT/K5A
	51TS+qGxoiGgHBeH5Xq0kU/l6mI8hytVLddbLPHNjPY/mvhcRtwymKEJWxD2lX3V+Uj/R5tzAkQ
	WqKMnWYBCzkLuELzfpg13AcFc8R6JuWa19jjTr/PdOyEYeY4etHGBJ7AAMtnH1xh//Ht/4N3az4
	uca06xivoJxQo1p7LDx5rd3NKVbNQEQ2mrNazmnUQfT1JM+rnBy6jHjrNkh7itD/GASpCjYHtB2
	U/5IbslU1rzvBkl2YrjrV6WNFRL7EWvBxVoQTGo7wL7XPlhg+e/izsYjVD7jhyGWp7RU/UPFqsZ
	xerqv7tt3K+HrotqhkY07wDum00rI0I1YpW0XXxZW1YN+4H7B42f77QEvYIxaGpouJwcG2M2xhC
	/VFEaO268gALpY2hTzb60lkeNS7gUOxMugnjOK6UsHNzUwZnlOaJRQLqYY4Wmszn5brEgWhZqGz
	mnKdh6ypqp8fxebj9rrdGM7YZhvFFIF+r/sd2+mx2KS7sq17njJjIByF5kpNmi6WHKAVmgeJejT
	HguPs8GJN1PYdRQVH9WR/nnPp6CGOC5FB7F/n5zXHu0piZefRFjjQhuSl56baSaHjKoweXDv6u5
	Xd+y5Rw==
X-Received: by 2002:a05:6830:270b:b0:862:8364:7962 with SMTP id 46e09a7af769-8668405873bmr16015176a34.23.1798406612118;
        Sun, 27 Dec 2026 13:23:32 -0800 (PST)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com. [209.85.161.51])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665a34eb0csm23355858a34.11.2026.12.27.13.23.31
        for <linux-security-module@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:23:31 -0800 (PST)
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7255d0d41ccso2464493eaf.0
        for <linux-security-module@vger.kernel.org>; Sun, 27 Dec 2026 13:23:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGD3S280OHrolE01xN00WOcTN2ErMht4r0jtvHATRsyx+VFrCealPwsn4ImUDiWMWBHPsA35WfMOlDdc+kt8FYlMogawCE=@vger.kernel.org
X-Received: by 2002:a4a:d0b6:0:b0:71b:911f:ae01 with SMTP id
 006d021491bc7-73ac5dd15ccmr9743410eaf.55.1798406611362; Sun, 27 Dec 2026
 13:23:31 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212232652.4115402-1-jarkko@kernel.org>
In-Reply-To: <20261212232652.4115402-1-jarkko@kernel.org>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:23:20 +0000
X-Gmail-Original-Message-ID: <CAOs+rJV-vv=_ZENn1d9NS6EsHb45aTvnYrgg98P2EPGp8CMjYA@mail.gmail.com>
X-Gm-Features: Aa3M54qXQKBw632RF-SOggJm5GkLK4Wj_3FpS-2WHvIQz5xNc4VGtu5s-JUg_84
Message-ID: <CAOs+rJV-vv=_ZENn1d9NS6EsHb45aTvnYrgg98P2EPGp8CMjYA@mail.gmail.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional CONFIG_ASYMMETRIC_KEY_PKEY
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	David Howells <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Herbert Xu <herbert@gondor.apana.org.au>, James Morris <jmorris@namei.org>, 
	Lukas Wunner <lukas@wunner.de>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Eric Biggers <ebiggers@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:29=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org=
> wrote:
>
> Many kernels need in-kernel signature verification but do not need to
> expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
> processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.
>
> Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
> depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
> Require the new option for the PKCS#8 private key parser. When it is
> disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
> from the public key subtype. In-kernel verification uses CRYPTO_SIG.
>
> The Turris Omnia and MOX drivers use their own signing key type. Let
> TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
> ASYMMETRIC_KEY_TYPE.
>
> Cc: keyrings@vger.kernel.org
> Cc: linux-crypto@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-security-module@vger.kernel.org
> Cc: David Howells <dhowells@redhat.com>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Herbert Xu <herbert@gondor.apana.org.au>
> Cc: Ignat Korchagin <ignat@linux.win>
> Cc: James Morris <jmorris@namei.org>
> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: "Marek Beh=C3=BAn" <kabel@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> ---
> v2: https://lore.kernel.org/keyrings/20261212212049.3904104-1-jarkko@kern=
el.org/
> v1: https://lore.kernel.org/keyrings/20261211181216.963169-1-jarkko@kerne=
l.org/
> ---
>  crypto/asymmetric_keys/Kconfig           | 20 ++++++++++++++-
>  crypto/asymmetric_keys/asymmetric_keys.h |  3 ---
>  crypto/asymmetric_keys/asymmetric_type.c | 25 +++++++++++++++++--
>  crypto/asymmetric_keys/public_key.c      |  4 +++
>  crypto/asymmetric_keys/signature.c       | 31 ------------------------
>  drivers/firmware/Kconfig                 |  1 -
>  drivers/platform/cznic/Kconfig           |  3 +--
>  include/crypto/public_key.h              |  3 ---
>  security/keys/Kconfig                    |  3 +++
>  security/keys/Makefile                   |  2 +-
>  security/keys/internal.h                 |  2 +-
>  security/keys/keyctl.c                   |  2 +-
>  12 files changed, 53 insertions(+), 46 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/Kconfig b/crypto/asymmetric_keys/Kcon=
fig
> index ca2c11f82e32..9a5f0dab74ff 100644
> --- a/crypto/asymmetric_keys/Kconfig
> +++ b/crypto/asymmetric_keys/Kconfig
> @@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE
>
>  if ASYMMETRIC_KEY_TYPE
>
> +config ASYMMETRIC_KEY_PKEY
> +       bool "Asymmetric key operations via keyctl()"
> +       select KEYCTL_PKEY
> +       help
> +         Allow unprivileged processes to query asymmetric keys and use t=
hem

The patch completely disables asymmetric key callbacks, not only for
unprivileged processes, so the description might need a tweak.

> +         to encrypt, decrypt, sign and verify data through keyctl().
> +
> +         Private-key operations are supported only with RSA and are not
> +         hardened against timing attacks. This interface is not suitable
> +         for security-critical use.
> +
> +         Say Y if you use the iwd wireless daemon. In-kernel signature
> +         verification, such as module and kexec signature verification,
> +         does not require this option.
> +
> +         If unsure, say N.
> +
>  config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
>         tristate "Asymmetric public-key crypto algorithm subtype"
>         select MPILIB
>         select CRYPTO_HASH_INFO
> -       select CRYPTO_AKCIPHER
> +       select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
>         select CRYPTO_SIG
>         select CRYPTO_HASH
>         help
> @@ -37,6 +54,7 @@ config X509_CERTIFICATE_PARSER
>  config PKCS8_PRIVATE_KEY_PARSER
>         tristate "PKCS#8 private key parser"
>         depends on ASYMMETRIC_PUBLIC_KEY_SUBTYPE
> +       depends on ASYMMETRIC_KEY_PKEY
>         select ASN1
>         select OID_REGISTRY
>         help
> diff --git a/crypto/asymmetric_keys/asymmetric_keys.h b/crypto/asymmetric=
_keys/asymmetric_keys.h
> index dc854cb737fb..4510260250ce 100644
> --- a/crypto/asymmetric_keys/asymmetric_keys.h
> +++ b/crypto/asymmetric_keys/asymmetric_keys.h
> @@ -12,6 +12,3 @@ extern struct asymmetric_key_id *asymmetric_key_hex_to_=
key_id(const char *id);
>  extern int __asymmetric_key_hex_to_key_id(const char *id,
>                                           struct asymmetric_key_id *match=
_id,
>                                           size_t hexlen);
> -
> -extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> -                                const void *in, void *out);
> diff --git a/crypto/asymmetric_keys/asymmetric_type.c b/crypto/asymmetric=
_keys/asymmetric_type.c
> index 16a7ae16593c..0ff8073dc908 100644
> --- a/crypto/asymmetric_keys/asymmetric_type.c
> +++ b/crypto/asymmetric_keys/asymmetric_type.c
> @@ -565,8 +565,26 @@ static struct key_restriction *asymmetric_lookup_res=
triction(
>         return ret;
>  }
>
> -int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> -                         const void *in, void *out)
> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
> +static int query_asymmetric_key(const struct kernel_pkey_params *params,
> +                               struct kernel_pkey_query *info)
> +{
> +       const struct asymmetric_key_subtype *subtype;
> +       struct key *key =3D params->key;
> +
> +       if (key->type !=3D &key_type_asymmetric)
> +               return -EINVAL;
> +       subtype =3D asymmetric_key_subtype(key);
> +       if (!subtype || !key->payload.data[0])
> +               return -EINVAL;
> +       if (!subtype->query)
> +               return -EOPNOTSUPP;
> +
> +       return subtype->query(params, info);
> +}
> +
> +static int asymmetric_key_eds_op(struct kernel_pkey_params *params,
> +                                const void *in, void *out)
>  {
>         const struct asymmetric_key_subtype *subtype;
>         struct key *key =3D params->key;
> @@ -603,6 +621,7 @@ static int asymmetric_key_verify_signature(struct ker=
nel_pkey_params *params,
>
>         return verify_signature(params->key, &sig);
>  }
> +#endif
>
>  struct key_type key_type_asymmetric =3D {
>         .name                   =3D "asymmetric",
> @@ -614,9 +633,11 @@ struct key_type key_type_asymmetric =3D {
>         .destroy                =3D asymmetric_key_destroy,
>         .describe               =3D asymmetric_key_describe,
>         .lookup_restriction     =3D asymmetric_lookup_restriction,
> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
>         .asym_query             =3D query_asymmetric_key,
>         .asym_eds_op            =3D asymmetric_key_eds_op,
>         .asym_verify_signature  =3D asymmetric_key_verify_signature,
> +#endif
>  };
>  EXPORT_SYMBOL_GPL(key_type_asymmetric);
>
> diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys=
/public_key.c
> index d71747d93b2c..06e33c075c54 100644
> --- a/crypto/asymmetric_keys/public_key.c
> +++ b/crypto/asymmetric_keys/public_key.c
> @@ -167,6 +167,7 @@ static u8 *pkey_pack_u32(u8 *dst, u32 val)
>         return dst + sizeof(val);
>  }
>
> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
>  /*
>   * Query information about a key.
>   */
> @@ -371,6 +372,7 @@ static int software_key_eds_op(struct kernel_pkey_par=
ams *params,
>         pr_devel("<=3D=3D%s() =3D %d\n", __func__, ret);
>         return ret;
>  }
> +#endif
>
>  /*
>   * Verify a signature using a public key.
> @@ -464,8 +466,10 @@ struct asymmetric_key_subtype public_key_subtype =3D=
 {
>         .name_len               =3D sizeof("public_key") - 1,
>         .describe               =3D public_key_describe,
>         .destroy                =3D public_key_destroy,
> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
>         .query                  =3D software_key_query,
>         .eds_op                 =3D software_key_eds_op,
> +#endif
>         .verify_signature       =3D public_key_verify_signature_2,
>  };
>  EXPORT_SYMBOL_GPL(public_key_subtype);
> diff --git a/crypto/asymmetric_keys/signature.c b/crypto/asymmetric_keys/=
signature.c
> index a5ac7a53b670..784cada449e4 100644
> --- a/crypto/asymmetric_keys/signature.c
> +++ b/crypto/asymmetric_keys/signature.c
> @@ -12,7 +12,6 @@
>  #include <linux/export.h>
>  #include <linux/err.h>
>  #include <linux/slab.h>
> -#include <linux/keyctl.h>
>  #include <crypto/public_key.h>
>  #include <keys/user-type.h>
>  #include "asymmetric_keys.h"
> @@ -35,36 +34,6 @@ void public_key_signature_free(struct public_key_signa=
ture *sig)
>  }
>  EXPORT_SYMBOL_GPL(public_key_signature_free);
>
> -/**
> - * query_asymmetric_key - Get information about an asymmetric key.
> - * @params: Various parameters.
> - * @info: Where to put the information.
> - */
> -int query_asymmetric_key(const struct kernel_pkey_params *params,
> -                        struct kernel_pkey_query *info)
> -{
> -       const struct asymmetric_key_subtype *subtype;
> -       struct key *key =3D params->key;
> -       int ret;
> -
> -       pr_devel("=3D=3D>%s()\n", __func__);
> -
> -       if (key->type !=3D &key_type_asymmetric)
> -               return -EINVAL;
> -       subtype =3D asymmetric_key_subtype(key);
> -       if (!subtype ||
> -           !key->payload.data[0])
> -               return -EINVAL;
> -       if (!subtype->query)
> -               return -ENOTSUPP;
> -
> -       ret =3D subtype->query(params, info);
> -
> -       pr_devel("<=3D=3D%s() =3D %d\n", __func__, ret);
> -       return ret;
> -}
> -EXPORT_SYMBOL_GPL(query_asymmetric_key);
> -
>  /**
>   * verify_signature - Initiate the use of an asymmetric key to verify a =
signature
>   * @key: The asymmetric key to verify against
> diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
> index a3399b6c5b37..290e9c7df5c9 100644
> --- a/drivers/firmware/Kconfig
> +++ b/drivers/firmware/Kconfig
> @@ -225,7 +225,6 @@ config TURRIS_MOX_RWTM_KEYCTL
>         bool "Turris Mox rWTM ECDSA message signing"
>         default y
>         depends on KEYS
> -       depends on ASYMMETRIC_KEY_TYPE
>         select CZNIC_PLATFORMS
>         select TURRIS_SIGNING_KEY
>         help
> diff --git a/drivers/platform/cznic/Kconfig b/drivers/platform/cznic/Kcon=
fig
> index 61cff5f7e02e..850319fb8c67 100644
> --- a/drivers/platform/cznic/Kconfig
> +++ b/drivers/platform/cznic/Kconfig
> @@ -80,7 +80,6 @@ config TURRIS_OMNIA_MCU_KEYCTL
>         bool "Turris Omnia MCU ECDSA message signing"
>         default y
>         depends on KEYS
> -       depends on ASYMMETRIC_KEY_TYPE
>         depends on TURRIS_OMNIA_MCU_GPIO
>         select TURRIS_SIGNING_KEY
>         help
> @@ -93,6 +92,6 @@ endif # TURRIS_OMNIA_MCU
>  config TURRIS_SIGNING_KEY
>         tristate
>         depends on KEYS
> -       depends on ASYMMETRIC_KEY_TYPE
> +       select KEYCTL_PKEY
>
>  endif # CZNIC_PLATFORMS
> diff --git a/include/crypto/public_key.h b/include/crypto/public_key.h
> index 4c5199b20338..96473f3f6605 100644
> --- a/include/crypto/public_key.h
> +++ b/include/crypto/public_key.h
> @@ -103,9 +103,6 @@ static inline int restrict_link_by_digsig(struct key =
*dest_keyring,
>  }
>  #endif
>
> -extern int query_asymmetric_key(const struct kernel_pkey_params *,
> -                               struct kernel_pkey_query *);
> -
>  extern int verify_signature(const struct key *,
>                             const struct public_key_signature *);
>
> diff --git a/security/keys/Kconfig b/security/keys/Kconfig
> index 3f64d60d0f8a..c0cd894d306c 100644
> --- a/security/keys/Kconfig
> +++ b/security/keys/Kconfig
> @@ -22,6 +22,9 @@ menuconfig KEYS
>
>  if KEYS
>
> +config KEYCTL_PKEY
> +       bool
> +
>  config KEYS_REQUEST_CACHE
>         bool "Enable temporary caching of the last request_key() result"
>         help
> diff --git a/security/keys/Makefile b/security/keys/Makefile
> index 5f40807f05b3..aafd28f7ee2f 100644
> --- a/security/keys/Makefile
> +++ b/security/keys/Makefile
> @@ -22,7 +22,7 @@ obj-$(CONFIG_PROC_FS) +=3D proc.o
>  obj-$(CONFIG_SYSCTL) +=3D sysctl.o
>  obj-$(CONFIG_PERSISTENT_KEYRINGS) +=3D persistent.o
>  obj-$(CONFIG_KEY_DH_OPERATIONS) +=3D dh.o
> -obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) +=3D keyctl_pkey.o
> +obj-$(CONFIG_KEYCTL_PKEY) +=3D keyctl_pkey.o
>
>  #
>  # Key types
> diff --git a/security/keys/internal.h b/security/keys/internal.h
> index 4cf6b8070227..1821ba1165c1 100644
> --- a/security/keys/internal.h
> +++ b/security/keys/internal.h
> @@ -316,7 +316,7 @@ static inline long compat_keyctl_dh_compute(
>  #endif
>  #endif
>
> -#ifdef CONFIG_ASYMMETRIC_KEY_TYPE
> +#ifdef CONFIG_KEYCTL_PKEY
>  extern long keyctl_pkey_query(key_serial_t,
>                               const char __user *,
>                               struct keyctl_pkey_query __user *);
> diff --git a/security/keys/keyctl.c b/security/keys/keyctl.c
> index 22cdec278768..8a905e6d54a7 100644
> --- a/security/keys/keyctl.c
> +++ b/security/keys/keyctl.c
> @@ -28,7 +28,7 @@ static const unsigned char keyrings_capabilities[2] =3D=
 {
>         [0] =3D (KEYCTL_CAPS0_CAPABILITIES |
>                (IS_ENABLED(CONFIG_PERSISTENT_KEYRINGS)  ? KEYCTL_CAPS0_PE=
RSISTENT_KEYRINGS : 0) |
>                (IS_ENABLED(CONFIG_KEY_DH_OPERATIONS)    ? KEYCTL_CAPS0_DI=
FFIE_HELLMAN : 0) |
> -              (IS_ENABLED(CONFIG_ASYMMETRIC_KEY_TYPE)  ? KEYCTL_CAPS0_PU=
BLIC_KEY : 0) |
> +              (IS_ENABLED(CONFIG_KEYCTL_PKEY)          ? KEYCTL_CAPS0_PU=
BLIC_KEY : 0) |
>                (IS_ENABLED(CONFIG_BIG_KEYS)             ? KEYCTL_CAPS0_BI=
G_KEY : 0) |
>                KEYCTL_CAPS0_INVALIDATE |
>                KEYCTL_CAPS0_RESTRICT_KEYRING |
> --
> 2.47.3
>
