Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823143;
	b=Uw4f1cmmkqpQaYnOBwWeH4XpO3ZGlC1GScxX2z3VMEhTgqind28sQ3EKseJWFsP2cch+
	 ssGwu1A5tVzxBeYQrFLMeGkMkA8ofpuRk0q4TUC8YJ1LrYcLRoZMKOXKhWa6uvL/4LdFx
	 Y9UUJF5I+qSGqR47xD5mytkf6gDtBPJ2f4E00sXpX/VyNeU3PJj8XiqtxC+kQ/GheYkkI
	 REM0/4c06gVpG/ZnnBE2Z3VRUzqZcegiPIKNnzfO7CSDG6GXhcFEnlwFqCTPwS0MeRuYW
	 QQ+kpnE4vqMeCLRrnqt6CKsFpzcdSaOJW/BZOsjO9mdWKO9+IOOHuzkF9sTgGkQ/aOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
	b=xbiKsbRTruoRlschsipJK4VF9gSAFDsDfb0lPUjhGd//fv3dAfzefrqrYHuuE145eJ4f
	 lInZn5n0pfShW3xqYhbbHDARu5Pnn8NqDoIiBlXXDfv6sjlYJdAHrPrzNxUE/QVteEGQ/
	 U+ZPfG81fhp2pGn34HQRwwwmg6T0q90KQIftfe7Qb4XRNzViKCtHRpTQOzgehH7bpKYyM
	 MhUkDHa6L3RP3sLye/cs0/B+2qiXdGcxzHgx3AOvXrF3w7PRp5sBXr3XLWkkCpufFZEHO
	 bzIKEWf+tV3TWce7HLCz6Q2R+DRM6XRb2qwFOo9cXaN+EPC3xnvhVgvsKP3UvPwBeqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1qqLWjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FE5606A332
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 03:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FE5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1qqLWjz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so4892715eec.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 19:19:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797823142; cv=none;
        d=google.com; s=arc-20260327;
        b=C5RehlILNXWUJpKU0kYTX3vHCAq1GbdPAS+al7SmXffSW2MrjrdO01gff+hOVpEME/
         qzsywuX/AjMy+Ddr/ayZbktkAagDPq5aW+DiwknFEi1wFImxtxQJi9tMCcs1wv9QxzyP
         JV91UFn2yfeZCdo+kAMg5+08GM3XUDgW2gFjKjLe1jJPb4HXMEgL0G1dbuVybi6QQGwG
         8Q2bbUpHGvA3Hf4rDqZrF9U/Qwp6GOOPoFl0eQ0H/U4WtlXbbAFGmB8HT/9sQ19t3zVY
         T26rCL7a0KW4ycvUOnd1rLu3aRiu/FlkKr3Wfrnqv0knvq0Sn8qUZADft6HkOHSQUcta
         Uldw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        fh=Eiyy0cVlmy/brqyLbc7Fi9FCLDnwE6NUOovPyW6EM6U=;
        b=WBX3Fy/e3AAUC3Bsi97RehABV2gchJkRVNo8yl7v/iVqL5uo7CfOhIU4BKjcG/CtkN
         z3snM5L905LyNXNNkm/3LOC6hE11sPITvo/O/2yTQ5niuBZF45N9Hm+bTF/xlQ1U8I1R
         dQdEXTG95hGCwYOTFQ3MjQ3fijGQKWENo/2axAjMD1A/6Ht9QmaKK5HvrHLQWrKpSY+S
         ZsmqGLjE4FmPSSrceD7pdKq7he/DXCaOfn/qeyuscnONQK3kHvTII4KK61M7XD9BET/u
         Z+2fuPFDQHZbzn22Rt5k6kFwEyqh0GvNPrXiYLp+WNiY6+vCg8+RPB1lOx8z2KGWZ0Vp
         9AwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823142; x=1798427942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        b=h1qqLWjz7kxmjEFZENNU+V80SruvBd9EfC9EYBPBZzrZJ8JgStaTx7AA6FU1nZVj+P
         T808V74WjOs6AgoklXTPGDoAMLVV8N/jJha5zwHDOywe3Re7uhagQGX7JV22ZW8eF8b0
         WiR1zzwkLf78/06jCLZ5bE3pGIm2LFFQvhj2Zkm0RzIIEV4INylIGrUvpFfa5NspZdOI
         4kF5w9WS/IUEXDxao7nHKOGz4//ULLTZptny3QjOk4WS8Pg79w9ClG3EVzoxcVysNTlO
         yUZnEFIE3X9RImQ910p+R/WkcWk8dni85ym6cVYSTYdY7ASn0TF9zwPZ+6oOKXYi+i6k
         npVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823142; x=1798427942;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        b=dEuYHk5XsLmTbyK5zbKGVFLI623a+WQWQAS8dliVkSiRi+VZocCKe/u1X8ncaS2Guc
         Y8gxbefi+oZIe6od4oKqQEMvoAOkB5Yq6Yoc477s7UYycFB2Rc3oaO97QwlT2/zCQpMq
         w9y16ODQdt5z9ZNXXTLnXDXkueZQ3zIk8KJ29TH72Z0gLpdCHmWd2zHOGdvNjTbm7zcv
         8sRkNq2dwMeBDbgYMMX4nBeJPlLcDH2tTbk74cPguA2dWEOhWYXx7odWQrAA8NifHCIH
         FkIO6VRwjuNB7OSwqMiBQj6YUXdjfRj7oelpw1SrR9q8Ff89kfM7xpJ5TBI2BsXJHLja
         dCKg==
X-Forwarded-Encrypted: i=1; AL+hErHMFB7YJa/Bcq/WManSf+Wd8vQ/Avb7tdeepC2DxIqrTRfbl6EilCgHZ/cdIRrhgQegSlZSC/zq9bjmg4xgHy6NWn6kHC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7/FChlZBrIBXvMLYFSG3CIo4QCDxZcUzHEiID1l9A/BMfeA2w
	oTkqsWY1+M2wzqfyp03be2yhZarmgoOs7X4eqjrkWg6KtxekJG1ywgyyxMCxqq3B9Ami6yjd8J9
	OVRRbKYb3Wo4Vtyy6t8PMzooV4cNzW5qZIa/j+GdFaVoJ
X-Gm-Gg: AZFdTZcHqVxCLh/ToOzbcP16T7GxY51dfFboRDseHqeAd1tCEYof4pMyozUEFu/nyYD
	Ty4YxCJzFWHSNaz7fDKaCv+PkYYgyWHXGAdwfoyVgEULSnicgqPpx2vmDO6KjCtMYcSnPz8t/m5
	Up6ubLKAvP68soLFM6nPfcZitPjxSvrL5xQaOfMOtD23W+b9IfIqPHzRbdSK3pDwBpQJlqYtV/O
	/UCtyEBlWHn9NBF5hClM3JJIB0Uw41t/BnzsAeH0UaPbKkcnOEkTjKFrZNJC039aag5rj084FvL
	ZO6tEIPRbEiav/gLKrgUxwjekSTYemYkQWiYRMZ4Gs/EJ8XdpRA/j+M/V4svX4YW8IBbTDLPngx
	xrXlNx0xtq0Q2WlY44+9chU+1YI+XoBoziILem4f2xjw65FI07jd5LpCoMuIiX9Wiv9eFa3y2vz
	UDAWbks4eH2+Ie7+XdPZQfV3QTaLsRrZ4Z0+rF
X-Received: by 2002:a05:7300:114c:20b0:389:d38e:935 with SMTP id
 5a478bee46e88-38a9a3c373amr5271994eec.29.1797823141701; Sun, 20 Dec 2026
 19:19:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 22:19:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 19:18:37 -0800
From: =?UTF-8?B?5YiY5Y2a5a+S?= <p4nda0223@gmail.com>
In-Reply-To: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
References: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:19:00 -0500
X-Gm-Features: Aa3M54o5VsaEyJ7VoR19dttY9XvjBT02BztRYouBf-CfrmgMdltTYvvZMlncO5I
Message-ID: <CALBkoDavTasL1SBWBH4jn06SQ-J1ka6UemSmK71kODK70cOFOg@mail.gmail.com>
Subject: Re: [RFC PATCH] smack: take the socket lock in netlabel paths
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Jann Horn <jannh@google.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Casey, Eric, Jann,

Adding Eric (at @kernel.org) and Jann here, and linking this RFC patch
to the earlier discussion on "[PATCH net] cipso: stop modifying live
ip_options_rcu":

  https://lore.kernel.org/all/0f1b2571-c573-4762-92fc-e3a8e4695f23@schaufler-ca.com/

I noticed Eric's side note there regarding Smack calling
netlbl_sock_setattr() and netlbl_sock_delattr() under
bh_lock_sock_nested() only, as well as Casey's comment inviting a
viable patch. In case it is helpful, the RFC patch above attempts to
address that bh_lock_sock_nested() vs. lock_sock() mismatch on
inet->inet_opt by hoisting smack_netlbl_delete() out of
rcu_read_lock() in smk_ipv4_check() and taking lock_sock() in both
smack_netlbl_add() and smack_netlbl_delete(), following
selinux_netlbl_socket_connect().

Sorry for the separate thread -- I wanted to make sure the two
discussions are cross-referenced. As noted in the patch, it has only
been checked with git apply --check and scripts/checkpatch.pl --strict
on commit 015013480 so far, and compile/runtime testing (KASAN +
LOCKDEP + PROVE_RCU + DEBUG_ATOMIC_SLEEP) has not been completed yet.
Details and reproducers for the resulting double kfree_rcu() race
against setsockopt(IP_OPTIONS) were sent privately to the maintainers
and security@kernel.org per Documentation/process/security-bugs.rst.

I would be very grateful for any feedback on whether this direction
looks reasonable, and am happy to run the tests and follow up with a
tested patch (or adjust as needed) whenever convenient.

Thanks,
Bohan Liu
