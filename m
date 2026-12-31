Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677867;
	b=y7Ypv00JD2jOdyBOKS9SHM1owoRZ01RTBhPrGzTElpBhNE5tjpok9qZ1K3Z4nk2i/N3d
	 YAqjr0qCFZoBQhwPRpUfFkNQPgsS32uJnOpSKhMEmoU+5IOMRiJC8iyIQbvaGaMde8Byc
	 6akbUngfyjDUZr+ta/YJJKyGOF3nAboW1YVyCT3lyb99758v4Y/EAqCWaT4gY0szoO5xg
	 cNfCgzfmefoQcjx2RDDS14q1anaCTRsvPa4KP+d8vDizB1unXTn2KGnr+oEhpGAK5Yh/9
	 V9Akdmfzrt7qkk9YahyKwsfcDdPLl+BzvJ0B+1FJlhfAF6b3XCOoej6Fz4PVfWnSnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677867;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GCFj++F5xGoESauV6SiQNwiiqMOibMW3PHdbRajke1w=;
	b=AjU1pbhBQJVQUYVRB9BljInJI84a0d/31m2Fd8weru1EqaKT6HPQ7zrC59orMnqTLktg
	 e8oLTBMTCi4N8AJ1lkhI66RJG9ANYTAFKKuvJdPrMPiUyRptSyyYZgRH+LVR64bs4+DWK
	 GC4qp9Q2wSAhogBOZyG9FbiaDQcubpS3YSjqatVEQ4DuLPWLo4V8v9al+BCX87VAdsvCC
	 tii9B19RAqODvy5hBtcVaAVAu0k+ALf+Nyd6mYpXy6FwJCqwpPnUb1I+DX+Ax37Uc8Hhe
	 XNHiXAVk6oZRMlSl/5ZLVhXzuoLuwU2lxAN+AckWPhfbAeMYpTCzJAYmpHNeE4fJNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULqz5Kup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A10606A31F
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 00:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULqz5Kup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9106B1F000DA
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 00:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798677866;
	bh=GCFj++F5xGoESauV6SiQNwiiqMOibMW3PHdbRajke1w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ULqz5Kupn5Ec/JLiPZ8WyVyW92SBYYAC+ApGkCH5FMEZ8rUSu5cG57nnQOnUKiyDW
	 EM0BGxu730nrYF56ogQSff/AXaMF3zUN4PNoY+N9stRDp86jWUW3HR1xtNTORs9Ai8
	 g/k5gbIlC+Ijqb7LkwO3jqPxkgLuA0ZPn877GH3WuaF436XJ1ezH09ZwsWlZEYxR8K
	 jZp+foV+mfwGfQTmQWzYFA2EFy7Rps3kaF7E0rVeIxZwvKsvRto21Z9/o3MXO2FJ3F
	 lH/qsqAp6cz1ZpALMB0UPG9zDRb9RqH7TX+d1mnX0wOC/2v3uiwPaTnTv1IhZlnPcO
	 BCIWGW+mylRyg==
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b7839816d1so11039750c88.1
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 16:44:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGv/7TFJ2hYu7GrYAbw6cnooouS26lMM7FSMbldK3gDhcZft433BhI9r5oSG9vNM4H16d/wvnSNXj7jI88lCT5B60RhBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEYVC23d8aXkVKVZDxzkjXtrdtU5lAWFCk+VQtUXbKBX4K/xZf
	O+VoBZS+qcnDhI7GVpLOdYssWKGngAC4yo6Z8oLBSRjyEaTmyXUq9VcqUTZHRRN/RUZJtXkxGmZ
	sUNMH+c2A8BKurmjPkOHRlxSu1we+z6g=
X-Received: by 2002:a05:7022:b190:10b0:1c4:4be5:c872 with SMTP id
 a92af1059eb24-1c9b76f9b75mr28402092c88.10.1798677866140; Wed, 30 Dec 2026
 16:44:26 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230230436.6280-1-wanjay@amazon.com>
In-Reply-To: <20261230230436.6280-1-wanjay@amazon.com>
From: Fan Wu <wufan@kernel.org>
Date: Wed, 30 Dec 2026 16:44:13 -0800
X-Gmail-Original-Message-ID: <CAKtyLkG-=2HCVPYAKOMge4Qcxn=q4cODwyR3qXMM_ZXAVbiB2A@mail.gmail.com>
X-Gm-Features: Aa3M54qCp55hCmqsbpykqhq1K4RRHAUwN2ltiAr9QCT5Ic9p-Fm7M7ccV4FGfi0
Message-ID: <CAKtyLkG-=2HCVPYAKOMge4Qcxn=q4cODwyR3qXMM_ZXAVbiB2A@mail.gmail.com>
Subject: Re: [PATCH] ipe: copy the whole plain-text policy in ipe_new_policy()
To: Jay Wang <wanjay@amazon.com>
Cc: Fan Wu <wufan@kernel.org>, linux-security-module@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E . Hallyn" <serge@hallyn.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:04=E2=80=AFPM Jay Wang <wanjay@amazon.com> wrote:
>
> ipe_new_policy() stores textlen for a plain-text policy but duplicates
> the text with kstrdup(), which stops at the first NUL byte. When the
> text has a NUL before textlen bytes, p->text is shorter than
> p->textlen claims, and ipe_parse_policy() then reads past the end of the
> allocation, because it calls kmemdup_nul(p->text, p->textlen).
>
> The in-tree KUnit test ipe_parser_widestring_test() does exactly that:
> it passes a UTF-16 string, whose second byte is NUL, together with the
> full byte length. With KASAN enabled the test fails:
>
>   BUG: KASAN: slab-out-of-bounds in kmemdup_nul+0x51/0xb0
>   Read of size 116 at addr ffff888002324b80 by task kunit_try_catch/115
>    kmemdup_nul+0x51/0xb0
>    ipe_parse_policy+0xfa/0x840
>    ipe_new_policy+0xca/0x1f0
>    ipe_parser_widestring_test+0x17a/0x280
>   The buggy address belongs to the object at ffff888002324b80
>    which belongs to the cache kmalloc-8 of size 8
>   The buggy address is located 0 bytes inside of
>    allocated 2-byte region [ffff888002324b80, ffff888002324b82)
>
> The other callers pass either a signed policy, whose text points into
> the PKCS#7 blob, or the boot policy with strlen(), so only the test
> reaches this today.
>
> Copy exactly textlen bytes with kmemdup_nul(), so that p->text and
> p->textlen agree and a policy with an embedded NUL is rejected by the
> parser, as the test expects.
>
> Fixes: 54a88cd25920 ("ipe: add policy parser")
> Signed-off-by: Jay Wang <wanjay@amazon.com>
> ---

Hi Jay,

Thanks for looking into this!

The IPE KUnit tests are still around for historical reasons. We've
since switched to testing IPE from userspace.

Since neither the built-in policy nor the PKCS7 policy path can
trigger this issue, I'd prefer to leave things as they are.

Thanks,
Fan
