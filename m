Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578414;
	b=ozKgEoykgfnabkYmk15/ka++xN9YZ26x4C/PkJ4LXTbz8/0++GFR+AoJxxGvh3MQ3Mo+
	 dR+hLgdOV7NSZpiBCYfCweKEE08uPt0PdxZCTAMfKhlU+9b8wUzAyV5VevPVHIDcaYxnH
	 /LXfFiuVNvUmiZAhjOyEBnQKcECTnyStqwAjJvpZaaKcv+t1EEadPHe/prnTRZCpWl9LJ
	 sh3+lXzNarlLeLZIQmUx28Ps63tRbHUKSdNTy5fIVdJTmyzJZfVAhDsuvUfq9DDw3BEPO
	 QK+VPnGQyGtac3GaczqS/c6szt96E+3m9BlD7L+73IuNQS1Jxa+J5t60IhXbEXKIyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
	b=to57ElUPyqN+UAlFwP6bDiaunhi7N5o07lEEom01PfBCIGArRCXABfDapAWeXciNoELq
	 PPcWOSnYhGsbO+8xQHWjpaAK2ELrKbJnwT2vdI71pJbnGdKHg6rmK5q+xwrUFD3nqzJmK
	 1O61SAq9Xp4rsjDzsI11YMpvCViEbvs3+duYw9EG9QpSoHE3NXaF6MEPh2C75QcwRySu9
	 oGRlVEBjJGiU7yADOtqHV546XdNC/ikivvmbCCk31ODQgTOose1oMACNziZfNU1PeCsoQ
	 Es3SXpfpR7rh3WodSPSjIhw7vGpuhLQ7KJmrUalFqu8jHOeCulGRjgt+D25iAo1FJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="FZnsZy/v";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49098606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49098606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FZnsZy/v
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5235be7be9so380572166b.2
        for <linux-security-module@vger.kernel.org>; Sun, 06 Dec 2026 09:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796578412; x=1797183212; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
        b=FZnsZy/vq0vneKdu8vFX90tAiqme30fhtD/5670zdVsC80R9Sb70TUBFHp2ozpHZK0
         D14uwjIFHFJ4U7KfcXX9OHRaAAvYi9q1vLk9nobIe23mZLn+PDm7xILABuqVcCG0P5QS
         Wi88MgWtHfZwi0N20gailhDEMAPylPTsa3Up0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578412; x=1797183212;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
        b=dLcyvW3vUja9PlFYLAiYJwD6wgUf2ueG1qYCIJty+qQXoW+StR7m8UNp8kuK8VO/50
         6fx6DpaUqAzoReZhbJxtYkMN6OsORSMoollla3ZXPfCK6d+hW3sc2yD8sE3JarTDKoOs
         zhiyOLqexTvQbYfQ/XyHfzkR6DLha6GSp1ubfYJb1FtbcEGFCPiIK14TwUgoI/3roiha
         iLt03J8AdgH6jukUnH8CDz0ZvH58fXfqwxP9P+YhxPC0+U4wJrm8+nPwFeSSpbVdRVER
         q6UrkuOsr7Hky1IDZYWVaL0vgl+H2TtrIf9Cp3YQbwMlZVSYhrVnthycOYWt1fZXg1iy
         QqEg==
X-Forwarded-Encrypted: i=1; AL+hErF43nWtAFLIKGF49Umac69uU9kTUz/wXHqt9C29fkSO92j2RwDFOmG6sqL8sZum24tM5ep4U4CySYK76S2Tikv3ZDLyxFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0OzQ7WY3SiGrJphJF7syEaoQtNzOVtWj4D3O+v5XQeGM2l5kU
	2xz7a4TvNdPk0liU0cCRqIg6QDia1MmYxnGRQGZnjpKCMvwjBKC2X4KLcNustHFKAAa9OvG9QCq
	dcSB/DX4=
X-Gm-Gg: AZFdTZcgX+X7eilvA5IK3PmP1Zcd4v5A5NaaLB3pn5FjrlF57VG+ra1kTv2IdUJ2v1Z
	A9cuB7SIHDTV09OsEE0ZXiWnZJpXiH3/Cs+1lvDB0FAK7TbiVKc+LYL4AMlcqLAn5oCDAgRdukH
	2+ZhUdbQdfVg1ExRxL7hMtcddq628c2w8goM+uveuuCWbKojJX4hJareBkHRP5Edyr4SePh50MT
	u3LKNW6BhqPvmaF0xh1o3chHDVezGrmm41gmfDPu0p74h95J5eI+IlMT3AL7uwOyBFyR6CFcGNa
	rJKp1GFVE8py6PBjOftrSJr/lSCS9DwVJoFLsZkUEXWnn7sbbkU4qYzad0kcuZtPsujO32D1CYQ
	lxxp7/bUT7Ok2WpyuLDJbrOj5xcHe9wkutVZf6F6TRbOnLNRZAk9xBSbIiQi08ZPYN/HZ/s/392
	bBL2HVLLaK+iz2TYUt2pWY314K8VSKynj9ooUO6Pp6dLaXq5QkKCOjO/X3+V+7FtXHXPRjcM4va
	QDe1UQArT5oY1MnbBS4uAlV5fVe1QLWTqNbjV2BHYCXfUs/ISlNXA93kualxAlQfe8OSG7sFFv6
	kzgHYuWMB9xFFwGZicBFaKReuXNZuagZTxUxvD656JnIuuBM8Qt/mPgxAP8H+iB1gDIV2eNyM7D
	9PQ==
X-Received: by 2002:a17:906:478c:b0:c52:559b:9cb4 with SMTP id a640c23a62f3a-c5261ecb0eamr487271366b.3.1796578411581;
        Sun, 06 Dec 2026 09:33:31 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm348657366b.47.2026.12.06.09.33.31
        for <linux-security-module@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:33:31 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2789315a12.0
        for <linux-security-module@vger.kernel.org>; Sun, 06 Dec 2026 09:33:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDogPq+knEjisEw7ND4Q9iYaNLTxYZNpOIb1YaVNzjEozOQ8WV1XDB6EqHx1ke4GmVoiYsX9Vo9uGM4ocF1uckvlDHmPw=@vger.kernel.org
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr5013924a12.7.1796578410771; Sun, 06 Dec 2026
 09:33:30 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net> <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
 <20261204.phoo5Ehaicoh@digikod.net> <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
 <20261206-mokieren-masken-perfekt-1a9ab67b7afc@brauner>
In-Reply-To: <20261206-mokieren-masken-perfekt-1a9ab67b7afc@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 6 Dec 2026 09:33:13 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
X-Gm-Features: Aa3M54q2slgllOH-nypfMlKWFp20VkN27VszXJ612PG_yk7-FNEbMqNKFlQCHZE
Message-ID: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: Christian Brauner <brauner@kernel.org>
Cc: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 08:40, Christian Brauner <brauner@kernel.org> wrote:
>
> Yes. I'm appending what I think would work. But I haven't given it too
> much thought so ymmv:

Ack. This looks like a fairly solid design.

What I really *like* about this approach is that I think that "wait
for tsync" part actually looks like it could be a generic thing and
wait for any random cookie.

We have something conceptually fairly similar in the wait_bit code,
and in a few other places too.

In fact, I *think* this code could strive to look like that more
generic pattern:the hash table could possibly be an array of
wait_queue_head_t's, and the entries could be a standard
wait_queue_entry.

And at some point we should make that a real helper pattern rather
than open-coding that model ad-hoc (wait_bit being the most generic
and widely used one right now, but we have the exact same pattern in
the folio_wait_table[] thing, and gfs2 has it in glock_wait_table[],
and DAX has its own wait_table for its own specialized locking.

But even if we don't have a generic helper it's probably a good idea
to at least follow the rough existing pattern of "hash array of
wait_queue_head_t".

Hmm? But yes, I think your approach is very workable and does not rub
me the wrong way like that TSYNC thing did.

                Linus
