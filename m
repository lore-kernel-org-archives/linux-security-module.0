Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433315;
	b=lml9iwj106ZhZI3GjAswQ3czNdbJUu32vstMLweirr03eRxOnpucR6ZEL55XNWeE8yq5
	 HRJv3Q3eDYQBK+osd5xPOYS//5FmOjRfH+yeYV2T8bbEGSy/lvKkwmPIXtun+h1D+HmI1
	 NM3fvDYOVxdmhvq8ZBlSnpK/BxDudPEngV8LZIkxyHdLC0OKe32XexTvEP5McDaanlZhz
	 mb6uJw6jwrGreBDq6+wcnxSvw4qTpp9v6t67nNQ0bljn1rX9VkYrMYrtBs5SljwsrkYHq
	 7QXz36yIgAjVBQ7pH6Ib9+nwfXGrmPEpP7zMqQGKUd4TYAs8rNDvEpCCb5KoPRKiE3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
	b=V6pRYVg7BEetLE0IB3RelD4rNCfQOfR+TAfokjEKrKO4ihI3s0YZW4iwiwEGBhXRX+bQ
	 DsxWscODp3KIsul11Jfh0xX8cHyFmxpmgmwIROzAT5Ce9Kw/35qfEtr3OJKHztifFILeJ
	 UG8Zc8h9TtV4h7AgTJC6iWVWh+srDdmonDZWymjCW4Y6emG9dpFuX+yx3ERn1hIUOwyRO
	 oeE+8nvmNOqxqU831J9qIEgy30YtT+jVWIoVnEknYuHFLwbSh6gG4sHd1vyveKQBTDJmh
	 QmWqa4h+aWkqHD4taKqVSvRSJWBbF+SgP9b3gCZcwVVWizEs6Nlb1BwOfdYpcNul/RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8F7606A335
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 01:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b503e2a87bso15596297b3.3
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 17:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433314; cv=none;
        d=google.com; s=arc-20260327;
        b=JagIf1R4n6nZsL6d6Wz6yzI1gZGULWf8XYx0sYa/DMqc2IF3Q7OmsEGZWGXQQuS+EP
         bkccU0AtcdkFlpqLN6PZRIN21VACaDMT5QoRuGrNjQndIUSUUiWahh5WKXSgxCfLuUIU
         52k2nqzUAbLq9HExGo5DENol8qsjvXNkHVxyQBFIKLDdUqwBYzgmN5aYC3Tf3Pwtog7N
         JhCpSjfojAlmEVJCo11ZI8899cKUR6RsswXh3rLzKWRqTKaOXiM6+V9g7Mdj7dRQfGAt
         dzMCScwdGDNiEpF4twvnXO+BkBieidAJ35a+DwsVluxgMYM+gD23p6BOMCkdmWRkCTRQ
         n5jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        fh=0LUhLdbPTQ0wuPq+zYDRq8dnDChyWOxgV30z5tmxTlQ=;
        b=ANoZsoChPmy7X7UiTeiGCL/1CK/MPvUmqw0Zi4HvsIgfjN0xpPXhLy+63aD44UC1a3
         fONDWBRGnC/hArkLGjNxKE/lkPSz6uNyBMdnzKqyKRWS4Y4BMK3TpGL0l6H+rSssKn15
         Ei2nv008TlQXOeS5nfI8QFhv/h0AFZmnoqvOotnCkoZN4VfDB56/K37rOlUGNnO4a+WT
         e9i1tAjciepKrhxfRl5sNl9QBdhFJDFb4AY/VcXDsmVXIIKUvvrandty/TKVQwh3Wt5g
         pxw8DTsdkmn+dqD7ADwReoc+eamv9izMYsHT2iQnUmv+VyHOE2PWi/dZaxpv2RC/+bwV
         3piQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433314; x=1797038114; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=m91yBdCKKwAxoTyvs6UHLbObT6gO10JJwwR6RVCNCYLxoLjlMD8scS7tfNexW/Nidz
         XRi01Kh7cXe64F0jGzYbjVRXUV00dXEmI3bc+j8tM/iQSSZaa6Pb9E8dzbdCznybGgZf
         /cU8unVdeDDDLyjQ/X6snz5IhEPb65+Br24qPz8MnAf3/18+MNY0wn7usJ1FOiRdTmI3
         NU3/cq2bkgNd71zSxPeXMbySHMRZ3caPPYuXfIyKIhQvKag03kaszYzUTNVbWAgwVK0r
         KcdvlEtYSZxYnspUimqCYJ0HuXK19nxqmV0SQdZP1yuvdwVtsKUzGRA+5vQRWUogppY8
         fEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433314; x=1797038114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=LYHy9az4rZ6rr/HXyMZS/+q7aybL0ZqonHFzzrDWjQvjGS5l0nYDg7KXxL6/KdiA/e
         3bO+VvjQHSyAejJot6PEzPud2PSghUkZV2eouqd3YsYotRr5QHFAPtH1ows9fpiRA877
         R1u9pwg7RK6qPvg7JkwTJhyi4kGlzVAIp2wfsxLrWZR7eBzqBrhR62Fwgx8jeQu0getG
         8vrAv6bw8YYQ8kgKm+Ta5TnNZPaY9WVkeHLPm/KNea29iAWfpzKXix8XaAlu5u2g+Cdu
         KuYfDtg79iZL1AmbwKbnWPkGJ6GzsGmJXQkI9vqG1dSpN0Tn+RS+D2rVzBJczXY3/gm2
         BSWQ==
X-Forwarded-Encrypted: i=1; AL+hErHevqYSZd+Qwt9LB+Iqxl9TuRdIYlLWG60Xwtk6qdK1dZ5ieii29vtyr/Ao277DWYXpZFoiAH/bms1T0+a3cKdj337BgrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMfLAptdXO2/OYBPKHzfrpHj+9Bq8MgS3t9/Hx30C85tYf1Tj3
	YQ6UV5M+ixohfG7XlrDI+tEmdNYrpQHLvgeAu2GeSt8wyS7X2XPZqewqQ0EjAAVcF1bYs6RnTWr
	eJ7noAHomEWTJYZDJUuzWdH7psxcrNBU=
X-Gm-Gg: AZFdTZdWDgGkZBQdWTeus07j2alIIiXNzpzgmmMDMDYp8BnK+P9kMxgiyp2lkPbOQ0b
	FSnwl8ZABl3E98tWMAUkO9tKPsbsrtWZdI0yOIy27oeZiG4V6R6L38qbppuNj7vz6cvk3+Yg74s
	HiBXfB59c3XGlR7PNNv9d39WA801UEAjfjFDV7Y//ahb+s9HTyDl8/LXwjm1Nfz7ACiNfY96JRh
	3azczDAns8aP/9rVwwft76MfDfD7dyZHKkH1OqndTzzDjndNPzRawBO6qwqyLC8cOii4Yi5l4jj
	n+mhcNTpfrMSBZvsXkv8+x8guonHFqb0jE4/TZbY/nyF7ZbmEr1W4S33ghI4FYjgwVwDkU8TqJl
	1z3qiTOY9khIeMoQ4Bl6SAulAa4PqWEUJPggbYTg+xetRXt0QG7tscNnlKQMif0lDjMM+bs0=
X-Received: by 2002:a05:690c:297:b0:8b4:f46c:cc71 with SMTP id
 00721157ae682-8b660d6c0a0mr20363117b3.33.1796433313858; Fri, 04 Dec 2026
 17:15:13 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:15:00 +0000
X-Gm-Features: Aa3M54ppRiXUuIj-pXBHITY8LVb-ZuIOesnflNuX8W8gOnCZMcY0KW1Tx1IFv44
Message-ID: <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > Hi Kuniyuki,
> >
> > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
>
> Hmmm ... ??
>
> I remember Christian and Lennart didn't want the filtering
> capability with BPF and rather preferred just a socket option
> for all or nothing.
>
> What has been changed then ?  Any context ?

I wasn't part of those talks, but what happened is that AI tools
figured out FUSE exists, and our security issue tracker is keeling
over :-)
So we really need to be able to install sender-side filters to stop
certain types of FDs, like FUSE ones, from being sent in the first
place...

Are you still interested in this patchset, or would you prefer if
someone else took it forward?

Thanks!
