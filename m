Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264590;
	b=AVapnlN5fSf4GnS/EvCta7CJEezIsXPTp/t2jgYuXV+5i19YkFzNB/5QPmRvg7Rxt8k9
	 BdsBzvS/UxaP5x8Y9DATYsizgtzCepR11ixpb/1E3eM0nQp7KEwKLj+xN3tKgReEFlX1U
	 k7Llk3iUaK1pJC83zcCfRW02MKzFytKba1W/JTRrhN0Mymm74gkrzi+3MijB0HQPaU93v
	 jiZCWLG7Mm6s3kyKYzykbsmNpdcVRj5jy63oXtEn4Ts+V0MBpSZEayWP/0zZnSY+D1yst
	 K8jVqYMx6jqSCOJNr+5GmnVG+TPTdGoTWHe4U+ZbJytRwc7s15vz8IdGUFOQ0oiBTyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
	b=oVZ7tbW4Oi7pMxTPYFSrLzsvsLydO5KaNHhQCfpXiCzx4tboTxI54B687k9bKNgHtYM+
	 EmtIw+x+OQAUpio/6MmovCPKQMZTMeBmZgakM9i+3nEv01Ihl/l6RNEnvohJLq7m86WjZ
	 bBlKo9DMf4YFQOuCP/QYKuhr63CoEpkS8pnby6PJ43ECV68jo2PDD+badGDkwX5VpMuqa
	 2fz0Zq3HwrtI7YKw0DYRLb9dJAbIhwN11wCpQg2XB80f1P0xxngOGn14pL/YXiAsMEySx
	 Z74teumIl4Cb7A0imtkYNULLpMOpQKOR2IzNpRr2Y7Ltg3EM7pRipM6m+CHyoPf9o2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FDC606A32D
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 02:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5647192a91.0
        for <linux-security-module@vger.kernel.org>; Wed, 02 Dec 2026 18:23:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264589; cv=none;
        d=google.com; s=arc-20260327;
        b=VXKDi8kplKIiFwdqDRVKDdA2endefrnSpOGPLFEzWoHaPLc29Dn3KxvLmSlivSZk+S
         byAxXqDK+u1g2VVevHiLCxnx0D6g5ef6YI7Xksxhs4yYZheJR/JzAtA95AFLugd34go+
         H0i6gbrUxIVbfaSaGtVa1W96iAG4X3Zvcv6Y/4uVipVpx5EWx8/j0BeyBFeFavTfWd5x
         Rc3cMF54/cnKfUUHk+OrvOwVZndzAjcpIRoKx1oP0Pkjy/nLw6Ncd/NtOZaIGyl59Ug3
         0prNSQN6WqgMP5nzGAhGMhZccJfz95DyzbyMO/9yKiO+W3v0Dj5PYoXd2MmSYJPRTRBh
         HXfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        fh=e5octGxoxBQqFNTIyYsZ3dGt6GnhGW75tUfMddixfI4=;
        b=ssFVZov8B9GXbI7VIrvWO4GTlBVnj1XS7aanNkzMUaP8dKIMHVkdf31WJ1O5PlcX3U
         alk4FrnsSK5cbJoVFGmSQDEi0Uv2mVsTXREjhsMB6HN/efrCZmL1pA4Gv6iZA540BzM0
         04pJoxdqyt3txppH8dhgcVdVNFYEq9YsUCCS1u29NTW3csHa8XFr8ggmoyBZAaYkTrTg
         PyRxC992G1Ji7qN5bwH32KpdyNonsN6+yQowSEwZPfy4azbxwJ6bnLJ6HiBRvSVrROMk
         Z+tF1Vr2HMOiTbiwDBwU06KKtYLsmO8wf4ceiC/8qAKKly0uwh5K77gOEUDwWCd47+Oj
         UKMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796264589; x=1796869389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=ba13v+kE64/u04Ar7bzlR1WEFtMLo06rLFM5GdubQdzb9/HVTVOTtwSUjxGm5OskFS
         AJLUeCCdbQYuJQgUnpDrmDx3x8PTd04+8ON+LU49DMuL/L99TX3iq8c1BPGZAstJmb1L
         vT0x5GxTQOu5Ig2owiI0lj8l5yhxNF9sd0lrQ5CiAeDyFZY5zu/zuLOkwA8tiAROUL5b
         ZRgH+JeA7y8R9GuPAmnvZIxLsibkpTq7DyXrWiHaL0YJ6HBNNCvP+YdumWM47UCTzBq5
         aWjOd+VubAOJFSe8CYjSrxOD6vMFqw45r8Zp9RJUuodt/9s/Bf26r1B80wWDobPL0mlg
         N4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264589; x=1796869389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=TP7v/iiP08f+CcFQEZn+UICDueXU3bKhcGdaVEC9GS29QdDK10esU0xsA7w/YRMsQ1
         YJ/iElkCQ8RRcgzEHpHd3dIG6XmW5Z0hreSQEtAI8X3m0mTr5Y5YUgkMX0Fweci96CQz
         hl0a/xig33eBPnFuIWJMl5RLRG+nwGZJUq7mSNn2lf9cnsp4hs4twixcXFLmVRpYeYKn
         LBWcPmV/nCQ6t7xoYvG35zlZj/pjISRjmAHMQP3042/GCx+Tv1FWiqFZqXnr8kM4E7Ye
         ufraY9zZHGRej03tRWG38FX7c4Czy8bo6ub9gUVj+GnwqDVc+w0pVxiJz9/T975QSrW5
         o+lg==
X-Forwarded-Encrypted: i=1; AL+hErHj7ZgAHnWqQdCqBulBbwKpirjf0xELXhiRTLNgrXb6up0/QqPlLIZplvWSY47xCG31uJtYHM/gR1pyOyCNKKnYtM86H6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+94kZvm6ef5hAAlc1tGjnIcp5JBOy1SWcT2SkeckXaaXa5GMJj
	U2ntAJIA3fxsJbu4Wk72udu/aXfiWQop4bzOa2btdZuW862SgHv9VecGmu92xVrqeHnWbPzu9vi
	ThclrCiynxly6qGwL04q+q86/n845ELfDWo7AjJ9T
X-Gm-Gg: AZFdTZdu7Bkgaik/nC02YxzUEdXrydvcO2eYb27zgsUO7XTU2K9W2vOwUmuiMlCVvHq
	K4wQPZGXubdWSrJFfb/GAF0ljKtYYNM6NcE+p1mAKoTdscyFJozyN7gt1YttYM9S58wfrgEK0nj
	hLSmn3Ho3xqTlIolhsVDsLEsKcHLcQHZAmSas0OdZgMs4yEkq691UKtz2lnqK8oA6P0Hd7VqfPc
	X8cwCbWWOpv5d52ioBgRFGoAni+FG3w708WWRwPI/OiezWJ2/u1bBqRCfu2e0PcLfDoSr2czr1U
	ylc9MDMJ3gCqN7DHMWK5silS1O1lrQwwFWxZMQQWagsUtqfuo96fUg+WkaZTW8eZOUalVK9Nje9
	WAXSYMfjJyc89nRUFGvBgLKb9zAh9RtU0vRFhzd8PgTKcJfV/XROi22GUxm0GQlsLNe/SlQ==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr27000421a91.34.1796264589301; Wed, 02 Dec 2026
 18:23:09 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
In-Reply-To: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:22:57 -0500
X-Gm-Features: Aa3M54r7IY8HxspoSwcxwV9DbKR7nom8AL02p45wk7bOUpe1xivT_Vnvb9JjAXI
Message-ID: <CAHC9VhQ=YAVmtidQXU9PE5nx85txy3ERQHMZjUGC4Ug6pjEH1A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] proc,security,selinux: let SELinux block
 FOLL_FORCE for /proc/self/mem
To: Jann Horn <jannh@google.com>
Cc: James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Jeff Xu <jeffxu@google.com>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	Ondrej Mosnacek <omosnace@redhat.com>, selinux@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 7, 2026 at 5:00=E2=80=AFPM Jann Horn <jannh@google.com> wrote:
>
> The goal of this series is to let SELinux prevent the use of FOLL_FORCE
> when a process writes into /proc/self/mem and the system is configured
> with PROC_MEM_FORCE_ALWAYS (which used to be the default behavior, and
> is still used by current Android devices).
>
> Android has SELinux policy that attempts to ensure that only trusted
> code can be mapped as executable in several system processes, but this
> protection can currently be bypassed by writing into /proc/self/mem.
>
> I wrote this series after discussion with Android security folks about
> the state of proc_mem_foll_force() restrictions on Android.
>
> I'm sending this to:
>
>  - maintainers for LSM hooks
>  - maintainers for SELinux
>  - maintainers for VFS (because I think they generally own procfs?)
>  - some MM folks just as FYI since this touches GUP usage
>  - the Android folks I talked to about this
>
> I think this should probably go through either the VFS tree or the
> LSM tree.
>
> The motivation for this series is that Project Zero managed to write a
> remote exploit for Google Pixel partly because of /proc/self/mem, see
> <https://projectzero.google/2026/01/pixel-0-click-part-1.html#whats-the-p=
lan-seth-and-jann>.
>
> Signed-off-by: Jann Horn <jannh@google.com>
> ---
> Changes in v3:
> - pass opened_by_owner as boolean flag (Christian, Paul)
> - call security hook independent of kernel config
> - documentation changes (mainly to adjust for changes above or suggested =
by Paul)
> - add acks
> - Link to v2: https://patch.msgid.link/20260825-selinux-pokemem-v2-0-b46b=
c64916d8@google.com
>
> Changes in v2:
> - change SELinux hook to only check PROCESS__PTRACE (Stephen Smalley)
> - rename ->introspection to ->opened_by_owner (David Hildenbrand)
> - rename introspect_mem_foll_force hook to mem_foll_force_opened_by_owner
> - improve comments
> - add ack/review trailers
> - Link to v1: https://patch.msgid.link/20260818-selinux-pokemem-v1-0-90cd=
2357ee05@google.com
>
> ---
> Jann Horn (3):
>       proc: refactor /proc/$pid/mem to use struct as private_data
>       proc: query LSMs for introspective mem access (if PROC_MEM_FORCE_AL=
WAYS)
>       selinux: require PROCESS__PTRACE for FOLL_FORCE introspection
>
>  fs/proc/base.c                | 43 +++++++++++++++++++++++++++++++++++++=
+-----
>  include/linux/lsm_hook_defs.h |  1 +
>  include/linux/security.h      |  7 +++++++
>  security/security.c           | 25 +++++++++++++++++++++++++
>  security/selinux/hooks.c      | 31 +++++++++++++++++++++++++++++++
>  5 files changed, 102 insertions(+), 5 deletions(-)

While working through a patchwork queue I ran into this patchset
again, which caused me to double check Linus' tree and linux-next for
the patches.  Somewhat surprisingly, I didn't see them.  I'm guessing
this was a misunderstanding as last I saw Christian had merged them
into a topic branch for v7.4, I argued that was premature as I hadn't
ACK'd the LSM bits (Stephen had ACK'd the SELinux bits), and there was
no real resolution in the thread.  Since I didn't hear otherwise from
Christian, I assumed he was still planning to send the patch for v7.4,
but apparently that wasn't the case.

Regardless, not wanting to lose these patches I pulled the first two
patches from Christian's topic branch (the procfs refactor and the LSM
hook addition) complete with his sign-off, forward ported them to
v7.4-rc1, merged the SELinux patch on top of those into a new topic
branch for v7.5, and did some basic smoke tests tonight (everything
looked okay to me).  The three patches are in the
lsm/topic-7.5-03-lsm_foll_force branch and unless I hear an objection
from someone, I'll plan to send these up to Linus during the next
merge window.

https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git/log/?h=3Dto=
pic-7.5-03-lsm_foll_force

--=20
paul-moore.com
