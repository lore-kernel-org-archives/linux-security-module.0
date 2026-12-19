Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=exl6W6tQPUNLg0dmDtZDW0cAAri57tI2carSPfUAil1PuNvAUInkYHdxE+NvIwEtuRdp
	 TCcoDlp2op5sxfONGrQCd04QM7RidCxSDLOpd8/dbIDFlx6S0XnBqrKZzlGWEUuFO9FS9
	 sCyPKqjAfD5AFlRtLVkwUInVqx5IEHTQWYmIK0IO6uOY/8FFvp1tPEmQOmn/jPIzKD+XP
	 Cx+YUOEfpZJBYJeQQRRTcWWR+7QvEU7tu+AMpd9euktHEG7QVqUBhz2ByyT7NUuxKFnir
	 GMaOKMflvyox9BDMr2ma3hG3Dxu0TZopj9CmEOaMX/LT3Z+IkUVMa6AKOD1SHZ3mIqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=R3TbZKCZXqHWgrscwbqjic7v6H65QefQTZ4luduidI/92L3dAVc4qlL9hN66YjCyytix
	 Sm2jMWH28OR/gD76AwPDE+iW5alC/E3Yqs9HI/5xShj+SCmCin+c3foeBJ5wukhrz+2bI
	 MBQY6fh4xzztOyLTk+WjTJya61rmNkWjuM8fuRVfMptJNwVo9a23zHw3Mcwtof/oyFS4D
	 rw/wFwUDVwu2c1kjL4riSnpAru1CM8pqlPn6CyE2FT7ilrcCGL90mDnpYuOIKflNTEoff
	 5T+KEWZLlKSaEkosKrVPs8MKYUZymDyO9YZK8XVpN16WNewN5C/LIVJHNLtOD4mWAUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638CE606A339
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638CE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4f5baa543baso2051365fac.0
        for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=WFlvhLgxN9s9rGWRUPnWl43HpdGp6vJX8Nulz70p6HFyO09hqk2oeYHhlZBRwaOx2A
         G+SOlrdVGKUxju7xZZ/A+Q0ZwAX1JxakZWmPedDnAa8hW7TwSFKT8G+MCsp6+89BsZn2
         dZlBjb2yqkQmaP6dz9TbHh3Jps9p9FubkVWtQj0xTFk43WzjYap2dZKTippn0V6ezcgl
         Kkv4+4Kl2SExEIuGddLFeyO2gxo3IhBeWNY0/Z8ij7puohNqEqo7S1c8cOkBJG6J3Uvo
         Yj01Sc9rZnQkBKj41XBDCMxTneJxEsZ5IsLzH2tdiBiRCwjsPLmo8poGwBB5Kei7D5wG
         qBGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=9W3+GNsjoxmAejolzpzNpn+pbGAAVHf9nM58Dm4YH+s=;
        b=JQelTc56dWPGnc9VQ8b82TLNP79un66wNC9uFoD2JUq5t2Y1zvops3OLVOl5OqJ6vK
         DH8dLAt4d55Rk3AbO8fVRbRL8XljY7t1LQwq0m3GtXHt/OiCrbef9298dS2HPSTKxig4
         TSAoWvS9Dvm1ullj4l+uSAd7nXXMTWFt4OcKQ6HSIOXhYTIrGrecoFWQfQqfiQsprk8h
         5VFVmyU4TqUiyrXP5VXJgz1bKwPm5TCkU9BSXqpEnhOb/sM95uUW32kQQu0UDNxAsiyZ
         t70SAKDWBZW4LLcuc/F+qVxfhiPjFOdb//clU+cAT45vmGxK9ZfmsQwGKjyXT8ucSS1S
         lUuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EYyFw7wsx6OW+ziG5Zu7Np+ZiAGFZN7VkhczDxqD6hmeCf7kR6kvxOtBsZNxegqN0P
         aC0i747L+5pIIZTbHthAdThCvFQhElnpbqfpdozKGhGCzmvk5Ue58b+B0d7VYTp9x3My
         LoZfDjZ/vqGfO+V/2Qvr1glLl6E0s7yP7blK+70AP+BYhyKCx5kk7Sn+74EOr073nV7L
         cLujk9IkFRsUD/D4YJKP1cVnufHQtsuZMUeX7ALiH7ohx5Cvr//rH6CwBNzLmrpyn9cc
         C/fQQciYtNO7IxT+QZiX9/g69mKbETL6RgMnnRCJ2BJHVImbbIoAd1dvKVQmylU7BvA4
         vfyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=uh3utXox/zWCJuOEKdjUQ5kYgf5Gf9u+MGqJpfl61bmWFEXZvXoAXEK5QxjGqrKX2F
         GoqSfsWvbfLZCkjHFlttaIlFUqM0hUiaQMkt3waalmBKn566aJemSbAUCtfo+fnyr0De
         BprcX8edPo/QcvlvQ7F1lv/7XRfb2d3rgFsK/UObBBF9xUwSSwDOffYhoFXatgV0eniF
         fUxpcSmRa6pn8DZSnISCj+ErwhQl/YtRtelmphu3Ugvzb/OkSwr8Z8M67/ygJwXiYYNO
         o2ZyU34QnqXUTxsZmpz1Ff2+fVZkdpAVWkgNq+fR+3JU/u/DOUTofXpaJvw4QV/4t6rS
         cWZw==
X-Forwarded-Encrypted: i=1; AL+hErGZmA+VSuZNHrYG5a0YF/jfD2StTpTK9IkKYWSnIg7Pm0CgTz5dLUvY/I4FDncXDhFGnQTLZs7tuVSilvVl/mMPVP2C3m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIypZVOnKmJ4VXdg4iplRaBZ92sLC8cZEo6iFbVH6O3xIEeEYN
	PWfiNaeF2MJL0guMMrt8Q4CIAFtCLxY/DcVQLG12Edtm9Lqgez5kwe4kUslvKo+FG5b1EricG/o
	Rq5g7qB1WxXOgkH6XwQW4FnrwcGM/A5Y=
X-Gm-Gg: AZFdTZf8FlVbJJoB3FfI66O0uld0viNbAbvezVm2eVBogI9Mvl1SS4BZrkcGQrpuBig
	mtoG2RsHvSKFfh1QkK6H7iyFGzCU0tqf8ZutqytTxWc2YNMpGquyDxnh2/UqYukOcKvpNxU8c4M
	o7uRSoo+K1OyA28aVQsgMxkPemD/ewV6qqYdZVpwCb+8FcpkrN5cJrLMiwut5DKrJNj4fXLgC1Q
	Doc4h1/E00C9slG/jJgOmNSniy+NVeOqhQkGWMxJ/urxEBHnX77nMqyU2dZijg29xlzPjQZWg7P
	DUTFm9Qfu7ub2GNaEiDlRIYJ57BRNdVEyBdYm9dXRMChS70HSBsyoHRrc7wLqUjzG0W06sr8AZ/
	7/SPDDZm/if8nyRSplJypUmugn8wszrmCL/F5zlPQZlSbAwoN73XYKLyZbzky
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
