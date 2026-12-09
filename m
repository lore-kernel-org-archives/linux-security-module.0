Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848456;
	b=X7weGW6pH+e5XvuzcyZtuf3WKnDMpBu+JLsXLAU/MwPHEL5fdYMNpN2OH6PHenP5f/KI
	 i81DF/Wquk+DY6Pr6xXrXOPEEcp/If7hAaXaQExbTBwW02flJ3Tr+BXAMXGv34SGEyCmD
	 Qf+SgHy2x3dZjxJfNxgNVArVvX2IkKlOMVc/XIO3VGXDoV6tZrZjY3ra2S/J9bpsGkVBy
	 M04hBXiOuFA2K6D6vib2pwvDbuuWpMk+0K9n22nbzpgkzXu5uitWiLZ0Y57hG+gvcZc+M
	 4ML71K53i1kJSxI+ghDtS2tXXOnv+UjV2SDuF0g6ioMYwThyugpMcs4esnbW4Ns9/2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
	b=uYODZ9F+FfgvCkVyh1iGL8ilpv4PVhrsKX4oYXdV+YEJ0/CwN02uNOq/gX15dl3LCC4u
	 KrahrVii3sQ2d30BQx8w4GXWymq8GB3ux+DGZC232BN0VJxSVK7mNviOLCbTl0kDwwZfa
	 lkxmpOvdInDEqHmGBC4TBY4YanO6GtypCyDsDKuDLAAIchZ2AYBkhan0DAfkt5nFfyN0C
	 eUSrQy1LTVdr9YEgfkwRUG2XWRaTNvSDFFXrEEYhJ0x2dpECNwHK98rUV/0sTSDJKqwXF
	 dBqUE4nPRkBdEb8gtE/zI6/6RTCEyPsHlgnvJn9OBhqLMsb0m7fBlhDLJU4tvbIj2gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D58D606A31D
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 20:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D58D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2efe591a1f6so5849885ad.2
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 12:34:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848455; cv=none;
        d=google.com; s=arc-20260327;
        b=oh9TrNq87n4PKmH4OHaKef6fl8XcHkKVtB3kHMk88HCH09hvpmO3NK05kOKnvWYH1m
         5AEdsTSLQCkUyCEg2eCb6tDLRaLgoss+ML1nNDOWTUV4Gxt/PsprqS5FMC/SBflEcxD9
         0ax17UaTDt6fqpa++JxyIc6nKj+IQb3LNRo62c7J8N2ZabsqAkIB06B7wS5Eq+XevWwS
         CD8yuMfrF1kweJSicfmwodX+/kEuvfiUCHXu3LDr/4KQ7mmxYaWMFRZlXUIqBtA/w69a
         prLFoF4gKhXtDMhvFDRPstbU1i+RjtVbdnT5UOSQIZShMdVSsJX/aa+pWjcdVhepgh3L
         Yu8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        fh=bWR2z5b/hNpBUT+FsnG8oXRj8gpEZOQ+mg/VP56q2Aw=;
        b=JLDeAVe6EdBu63kobEW3g6MZGTtvvVYjDX4qtSjxj0qoUu0Ch1VLImo1IcIOAGVvjM
         GPAvak4ZepHH4EEXbzueyeFRZs3rTFUEzBh9yqKGfabDRXXIhRPPHBKz3sd3mNbiyqh8
         3Z+CWH0nra42dLeEsl/ikQ8JF4PqzjujsJ8Momu5mWfZbj+eeCi7RaAh+Jwx/uJJWN/k
         3ynbQPAwo8nr6tVs19tLTWvbpnnt7Y/PrG4ynbUAUNyLVNcMonmDyvUtyNuRXZqBT9S4
         GGkOlMuqymLvxGhMjf7fVusi+9mE9XsBS21MjAxb2bsEUmaqO1cFBFDvREf1I0gCxRGH
         AHVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796848455; x=1797453255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=HYrsiXDT5PsmAcMVKyavBPrs9w8UHAsokqlHeD5LVRvZr66o2JQWD3VhRYLh7emBii
         dDiQX+LlDBqXlM3wOM/4oRinAtiiG1n1TUWDhgU4+BHSqqBtH51xRe+T7A1yxgiz2Tev
         GFF1BTJQtJyMFPvGPPy6BQT9CSJh1jLW9j3kWFtPVkZYwJ0DXCmgkayN5VFYMb/StRVG
         FJPk70tCrXJmc6v4wtVo3SxLlDDfvc5xgrsYO+c+JdvtwKnKo/w7OKzYUPfCH54owVGx
         VtmqqXPmCRvd1J5oEEGfhV8nNiVo9zkEZ1sncFFY+wfYyMXEU4j8TvnSsnIjoy3RwGgK
         oFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848455; x=1797453255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=w/lk6QDCb8nnMidHke4jtYtl5lQMkaVX+qznyQlrxRSt2LmU9zB2XbMefWieg6yySu
         P+uAKfRxsLHGW37H52e8c8qlbwyF3rErAK+oRST/mrkgV9SpqTMGe174LUgX5fSPDpgK
         KVwiYQ3oFauByZpajMKHNxmSrxM9VXsHuQi4I0t2KL+c5pXC+rLz9TQ6vvFru+sC2KmB
         0+TWgKUs0YKo33LhZhQ+pqaccDY3QP1F39tNABHrkcqE+IrHFr77trEhRRGkrcJhlZIB
         bxLQvDvScree5I/gx7N5+IIv+CG/b6buaYODSTkFIl2r9gSqb7IhzjdrP10mSqgrnuXn
         CSpA==
X-Forwarded-Encrypted: i=1; AL+hErGhWOK8poLc9qtBA6qF31nZHCRZffr/UOuT9ijiKRoJUeJBTdtndg5gz73KovsP5wvYSv008gzf2rBp+Ycj103r/F5OtBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7c/T1Vra29fY3Ti39lkS8h1GXZqjpGgUPrxmbYLxw3eOpBkDb
	+A3h2d0PyZ+qyNI88mFGfB1K8FwpOC7ffqpKBRCh+PeIaOBbRCaUAE1RxEsql9eUFc6i9I3Q5xK
	thZSlsy4KGQWjM9botZAsdH7GRyP2TajpB6skPULt
X-Gm-Gg: AZFdTZdqXmG7h6wYx8Qqb9z3ZyNTKJBdxwActVScIzMNaT6Xu5HnMF7CRhgIMFlxF7v
	124h+t5vOE4zn601+EakrsK+bjy+4KpVUXP82Bitew6YEIb0iAu59/Qn/pB1NELOo8NWd5SP0vA
	12FuQhYkfEqQPbKQfi86hXmdLZdNhHOVNmvOIxd+JsyushhXulwQr/FXbeSxqF4HvXCtm+lYQCQ
	jL4mFM9NobTLpAhCMF7sMNlWs6Lr1au6ThSHJa1BT57JAAuP78kZq4OGUroDlP35UyA616Qj2SK
	DBNgdOPpwbHHAUbEGX/bqGHfOSKzcvFZTUOv6B9UoRg2SNWHoH7Mlpq5iB/oN6BR8ZfopCWpwI+
	5KFrM0C8TIwVNkbyNpGwajgPfijGQhUCBa0WcDOOSjObPX3Ird7Sxy9OcDSEdPadMXP4R/UnoRL
	HuhtNQ5trYR2ABpw==
X-Received: by 2002:a17:903:3c2e:b0:2e9:3dd2:a90c with SMTP id
 d9443c01a7336-2f42c559738mr37434825ad.20.1796848454912; Wed, 09 Dec 2026
 12:34:14 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023171508.3460300-1-acrate@waldn.net> <20261029151432.27642-1-acrate@waldn.net>
In-Reply-To: <20261029151432.27642-1-acrate@waldn.net>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:34:02 -0500
X-Gm-Features: Aa3M54ogR_FM9BkrIBFQAhiqB2eH6j5hw0c1pFD86PTFmGHXSL-1K9wYQySinlc
Message-ID: <CAHC9VhSgTqS64i4s32Na3UnOXt7SKRM6xgBiOMLWgW6Q83qY2A@mail.gmail.com>
Subject: Re: [RFC PATCH v2] loadpin: allow untoggleable enforcement on
 filesystems which don't appear to be read-only
To: Amelia Crate <acrate@waldn.net>
Cc: Kees Cook <kees@kernel.org>, linux-security-module@vger.kernel.org, 
	James Morris <jmorris@namei.org>, "Serge E . Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 11:14=E2=80=AFAM Amelia Crate <acrate@waldn.net> wr=
ote:
>
> Some filesystems, such as composefs created from layers which are entirel=
y
> read-only, can't be easily detected as a read-only file system. In additi=
on to
> filesystems which are read-only without having a backing read-only block =
device
> I believe this is also useful for cases where immutability of the filesys=
tem is
> enforced by the hypervisor or the host, such as 9p shares or virtiofs.
>
> It is still desirable to enforce LoadPin and disallow toggling enforcemen=
t in these cases.
> This patch gives system administrators a way to disallow toggling LoadPin=
 enforcement even
> when the immutability of a filesystem is unclear.
>
> Signed-off-by: Amelia Crate <acrate@waldn.net>
> Assisted-by: Codex:gpt-6
> ---
> Changes in v2:
> - Move new kernel parameters to LoadPin.rst
>   This is where the existing kernel parameters already were, if its prefe=
rred to move everything
>   to kernel-parameters.txt I can do that instead.
> - Make loadpin.force_enforce select loadpin.enforce
>   These are the semantics suggested by Sashiko, I considered this origina=
lly but wasn't sure which design
>   would be preferred.
>
> v1: https://lore.kernel.org/linux-security-module/20261023171508.3460300-=
1-acrate@waldn.net/
>
>  Documentation/admin-guide/LSM/LoadPin.rst |  8 +++++++-
>  security/loadpin/loadpin.c                | 22 +++++++++++++++++++++-
>  2 files changed, 28 insertions(+), 2 deletions(-)

Since one has to modify the kernel's command line to do this, why not
just disable the Loadpin LSM for that boot using the existing "lsm=3D"
kernel command line parameter?

--=20
paul-moore.com
