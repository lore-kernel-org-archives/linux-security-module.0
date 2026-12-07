Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657475;
	b=fFxFzVa8wlEjb/7wolZ2LWAxl106SZHPot6zbPrq5XVC6fs1HrtZNfbXWp8GU25c5sPi
	 11D8slyGPWUcT30M5GqUPbFmFiaflwZoWh/bev1LaX/7p2jo4sRqRcKGshMg2JREEBiIQ
	 zcnK0Y4eFLcb+usvkfYc3SfXFjbc74RZUMPg03bNEMvJrNgQzAv8Ye2DshTwf3X7XuCT2
	 iBf/02cgqPRjlUybZ78nVoFB/khvHh8lidMuBTtG1Fmm73Aj09Q4+Ok9Pqsvwh8NPiJlY
	 Ai2P2mxssbRp0LiYPExu/DrrJa5sBgjCEoh22V6910GG7Fh4dTamoVG9nxeZChB3VEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
	b=YCTj3dOQzUNI1vAY9u3tt+pYikU+EMjvMQbBVX450TSriJRcRX/AWsMql//gowtFLzwH
	 N+1Ye8yR4WfopwN1fo6c1tfbe+GOOHRokE7qevq4D+yJSjftcMiw+d7pOEfxs/zCtHfED
	 AQsx8uEb7V7Uc5RYsXAVqWOgBJYiB/SYhoz1z9Yb8moU8+hzpoqkxAS18Njd4zTXz6yHe
	 MKfB/m4p+OsFthS6M5QmxLUyigQXjOlBVdOBPyBqa2XdUgs6IawPlsvBGeZtsSXeLW4jI
	 DhxEh+lt+0hc+XavsnBqayAk4HBJ6zNKgFSHTWMqGjw9PzKmZmgxJQlfblH4J5QnVQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B008606A693
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B008606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4612944a12.2
        for <linux-security-module@vger.kernel.org>; Mon, 07 Dec 2026 07:31:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657473; cv=none;
        d=google.com; s=arc-20260327;
        b=nVevb2GW4R8nX+cC3sgQEna9ZeLxpVlAclLjkaNthWoCXkmdejKGmozZnCQ932welM
         dFztE7/hcN5XOYB+j2X2Qn5U9PT6m7Nw9t9LnjuQa14t2+YtOfyPJBbK4qChBdB8nV2m
         2iWe4i4SY3/vEh64OBxWhRloVo93ZhhLdGczg8r5JPAeOvMeF6PgbwA6WeaxoDsBmfi2
         hWZ0kBvQRT9/wug8U0b0aHwdf6V34dHLWnT1tfUNwdm9mxIbTq4FQPYVKxaaUUxHePHw
         LWLxJOu0LNPBuNJ/qjTuaoIiKGkYsJNasnZqX7UaDOw9YZ6xB5UJFtAXoj4qWCcsZIMv
         YycQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        fh=QQVP3wCaOijOy7BI8ha7J3ni3rmafNCUdL326C0ip9M=;
        b=pwWa1pXzXIca3UTEBlFE6frepurqHPiS2eZznmbSTvrVjHaT1+R+/wEcQToIr/FGi4
         0sFUTRr7pXef4sS4WLSk7USzzWeQkyhpVP2W5yTw/8QpnlGlYJ4QvQwwTx+fPsnRoct1
         SBdZ/tOImqKo1PrQdR+oYFV8PwmW6S9KM48Hjp+Gv/mL632Awze4WZhGzkLu/VJjCzvQ
         MZkLuCkuXKKJgQz0rxpFp5frZp41u5Y9Nmd5B4T33r0s9K/L2Pd9RotTibfeFiii1Ope
         o9JW5bXQk/5AoX5TThJpRLuqisfZmF/0t8k947CJQxBWOFyP9Hl7qrQ6Ma7XSneQBhzf
         DrTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657473; x=1797262273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=Gu3UOK0q3xookYu2uT180H8T8TnBJ6cunxOB2Yg7zPgmS1H3V4+RIk9H/oRpmKWpXt
         ox2q2hxMWrG2uHOrLNq53Mm6ouZap1JecQOH5ZVd9xkoqJcL38ybkSrhZkO1olB9+t41
         miTG6bb032EHxB8/FmF9pwi5J3k4DVlX44lwLzH1QKu67vOd68vyqbLOKmb16UROgQiZ
         xSpVpyqeZ9+bhrzkn0PD9DWTSs/bcFDVL1TPpXIoUQFqIcP9z14EeeS5VWj0DiNjVpDP
         hnNbuwf2YHGQxwO7c+Dc21VWiqerDS0qzyVQNna/ptJsyRLgsYA+rAfEa/+XtpiStr+f
         rRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657473; x=1797262273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=HAeZRxAWYn1F7XmBFcP2f88vx07w7a/Msstkp1C5zMuZ/DZSa8HqL7sRWEJ31nnnbM
         nlZCfwWIjwcv0AAGjBfUyC9dm4OVnTZTP8JWZxLfUSzrbC0jan5GpVZK4dbsgWnypKDD
         0I/u60WRwrGHoWW8y4JnXnZyxoGX/jhL6cifjCsZKAEazha0ialbOzxAKoD2018FEAXS
         T/e5yEPLka22QcXLyAqpdCXAeSFiYGg+fybj54NxVyJHdmvALY41TFXKf7py0xZCzA3A
         kABDVkb9RE3reCrAzK0YWS2JCItILL59dK7n0HMPSnuNCTJ9p5ASqekClFEqwy1zOOsE
         PA9Q==
X-Gm-Message-State: AB4q+uGXKifbcWbfVpFMLXjPMSDr8qF/k3H+gUF25FRWvrcI3ZScJkfT
	Ic7jgumbMEwbTG7ilU4Rujsj/y4mUJUsBq/+EXrZ9A7hf5dN6yiIXX8EgdAcSLt7bBx28w2Dcmn
	nTMps7/1XCYd/iYR74crgUaXPYu4iRU1W6A==
X-Gm-Gg: AZFdTZfzHggxUYC4eiLzbWofgGxfp/huyyFV3gYUa303Bdwj3E2QiBMVzqGWUFJDw8+
	iErVQf9Qv7Vn6iWRf6zllAmFx8ImqyHXVz+MIuqBxj/kAhIg49/YCios/1uChp/HDSoYVe1eGUD
	PDupQW9BPHMd3qZtreXoYBLcgIzO1wH9L7XQ11lOmXxYIynySS6eLWtwl5JyZEtSa3+jalHrS9y
	t23s327NrpRXuzokbqrf4Vit64N6uVJ0LBg1IPKGFbrdWroO97KqYhBlvUVK2SZEIAATsDxHNgA
	GImjD04E2KuSOhCzDSMpgl3LW+z9ycyIiDtdvlAVpcCwBkLTaMt21HwJPyKODWl+L1+PtnEv4PV
	+WaUXwI52O9qqdeVqN9eh0sjV+/I6Ho6gmrM+aEMdl9PK09K6252aAcZrgOeEMEs70LeNr1CWR9
	q1KUdIwAznOGUemg6cZieV0/+Zkr7UOZJvIcGs8Q1ao0lh94HGbA==
X-Received: by 2002:a05:6402:2713:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6bcc2254933mr6524952a12.38.1796657472425; Mon, 07 Dec 2026
 07:31:12 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Mon, 7 Dec 2026 22:31:00 +0700
X-Gm-Features: Aa3M54rZe2OWJsGpute8yxiYytYpZgr6cnnAbDg1OEfj-8PjPZFHYP1VSFUuFAA
Message-ID: <CANTrAmxg9CGpJMB3pmEPvYvtUSF6kqkSQGdFxbzsLbhTGFSU9A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] landlock: serialize TSYNC without exec_update_lock
To: brauner@kernel.org
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	torvalds@linux-foundation.org, stable@vger.kernel.org, mic@digikod.net, 
	gnoack@google.com, oleg@redhat.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Christian,

I applied v2 on top of mainline 20eef29b7c84 (tsync.c and tsync_test.c
are identical to your base there) and ran my original reproducer again
(x86_64, KASAN, 2 CPUs under QEMU/KVM). A uid 1000 process calls
landlock_restrict_self(TSYNC) while a sibling sits on the parent side of
vfork(), and root reads its /proc files during the wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v2 they return
right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/143/stat: returned (exit 0)
[poc] read /proc/143/io: returned (exit 0)
[poc] read /proc/143/syscall: returned (exit 0)
[poc] read /proc/143/status: returned (exit 0)
[poc] read /proc/143/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

tsync_test passes 13/13 including the new sibling_in_vfork, and the
Landlock KUnit suites pass as well.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
