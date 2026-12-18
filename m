Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593371;
	b=JFp1hD3FK6OU7/L5xiOlI0VnYu60b6vfdnbuGGy2BMXdKfjjDogeZ1nNfV6Yi3qD9RVL
	 pxyQ3S9FyiS+Ag6LNssHSyTGEsUmJ0WyoMeGOFJ2hn0lkEJHl/zqvMHTggBvLSdNI3DeM
	 HeOsktzydUnnrVd3TIpaWlGgIQrFdasKxLo0rowlMlTArzI1oHYV006qk86l79saWpiil
	 8IKCq1DVVlT5gPQyBFp3bkv0litgE+Z6RM7hd1H+WV5tLypSVAf5Oh+A0ojwvi6BzNzrq
	 Tn/0FmnrndzhFTv0DXl9kB+zPpCTKlGD+P5IWWuM4Lc9cAwqhxyBrTB6qB/MX6lsKQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
	b=rvU4djD/izKWmQTK+oHgDq/TejREWlCtxBU3MwcSN47wkN06KnWJv611KldhD8L1dEDj
	 NZH5NTAPV3wDI76swTTdyfVswhPQynhkUNpepnzC10dlmPFE7xXxwkFpaf2bhHnzt7R4v
	 P8whvXxWZEetepq4C4WFjazRqOfVUzfAnFBSsXgND2epAScSmJNX+P0whK33ZwsTzRscv
	 26wJSpfLg45HM3Ij6F1xUUz+HLu4Ub1wYNQGffHzowOS3DWhBUQXPZ5UaW5Pi3VjBH7dn
	 idWpSYnhKNTeeTJ73bTvweEz6MK1gKCrfKX8m/MVg5na9OwllAitj6TW9LzENtNMgCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixsJ5TvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8951B606A32D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 11:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8951B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixsJ5TvA
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8643c9b869bso724489a34.1
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 03:29:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593370; cv=none;
        d=google.com; s=arc-20260327;
        b=DX5MueFhNJY4quqB2kfv9l9ej3n5vk4tqW4EGiqXt1jsVy75SV30CXJp0fs7r8CLsM
         5Z4Mu5VWDPLbVvuTAZTpEAIn03hEZ1rTg100GUH0rHc0mDbqR2IONvSOWrBcKsgbdi12
         o3DKhQqv8yRMjBNCVVudlyQFkwJOr3Q9nS8SNSNZeeA8In8RszdpJXFEYIlpTW+UW5tp
         cWoxnSXouRO2nQJqJK6FffMsKEbTVuSjiT+KjC2tYcrdWO5pc2dliLoVIPYg4Ki1+09t
         VQKH8N4XXP23VooJTaEFYAA483wGyEr1+VRsW9fRTrsttwSQT06YlJdtCg4JmLq86CS/
         2Krg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        fh=z9bHrG/yHHtrUD5iBLvYbtnPqxym0Nc7k279CdBNy+E=;
        b=QuEGobyyDIYFXQZE1a9AL70SVP0wJnVKp5DHOcm3pAcbFjZj+UqhvTr6UmM8zQzLcj
         txQQbiik9ImjOCpEUjOepTG16ChOC6s3kWqcVNSDixCJEWJ82wo63OveSCjVuecU5p37
         zZK3SXnvYI7JHVHElco1/zWG5t3BH0nr/QlHY1RKiy5+Wqh2JJzac7nPo8YmiIfiqgy+
         JyaHerjM2Ht6KJE3AUi9bpcTwSYAg9XjkBLnz3gTRFyZ9Ah6mPCyy2K2HVIV371teAM8
         as1/MDSwnzWdbRKaqBq+Ts8GoV4A4b70wPDea697+TF86g62Hd11kBTiqkg8hnxOVIp+
         2C9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593370; x=1798198170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        b=ixsJ5TvAHq5CkPloXTJmcSsn7QrgjBRTr/pLkExGAc6R6+aFaLSC31d2f+RfpPHEbP
         ta9hb35AMBOoycD6LMpSAvfxt11CmxxbRiv8AztUxWF3UJd2eC3w/4dvG9fMR+zZotqf
         RVkYdU8V6SleMxMYviIV6tzwY0K8xSyeVIKObnvANVn4V6kNwax3fdXZ1ifGtDIM0ih4
         fngtk0XrlQzGt/OkzDDx7gW66jZmFHEzGO6wPKjwCbeuqcInUwrQNCMT03buaG44d9wk
         LtM/Rb+qbeZKWnF7Jh7M42pTw5vw/IAM10gNoraagNxYKkAEG1DfO4Jh3WKlXp8TkTOW
         gzkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593370; x=1798198170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        b=MGQPTjHjEvYJUGbaDyPG9FhTuVsE4kMaCjJ1gvYWv8JwUYGMw+ll/Visz1IwlW6lKY
         KgrjVzUlyCadmC4OGqot+Ltrt3lyLoUt0H7PeNKrOb95RfwN+FtYUncAMUYDgnBu6nfY
         E/ra557oaRBlxsTJw3i4wjiJFs7Y8Bs0xs0oHMI9mzOiO66F78DBgrfqZ+MUU5lC4EHb
         vSQ01PBN8x6XyFqWAtINFE0X04ySzNDwkhm0ZlNeAKv6Gn88KyloHRDSI3wxnYg7QK/q
         ewp5Vth74/tNnYN4klLy6PkUX+34sbWYjarj9ReGQiMyR0CXoeSDsCzXXbMfJ9zvx/xk
         /fuQ==
X-Forwarded-Encrypted: i=1; AL+hErGHgT1ig8oYxckkL9GDi2IyUv5L2EoALMbdu+tTmwD9qmdxgJ1y/k4U6ZpX0gWIgOtlNIah/8CNE0pF3CpPmwRdsrvcvTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVohQ6tR7zyqBSKrh9Ed8Y0BRumPwVKaEY41bh5SaieKvHg5Y+
	Ea5haGLuzATmb6qyrzhBpjPaOQ8S7FdY/4vHuDvKS6dFa+jw3K899d1OWit7zFuN/zBbbAVcp70
	CjV/xo2C5Y+5h/Cx+zuAsnb4l4OwQi84=
X-Gm-Gg: AZFdTZcayCm4+5vBj5xcjEQIzjjjsaLW/Km1UeoGYY/MwOh79T48A1Bnsk/r9Ef+uFE
	HzT9VphLP1bk2bb0EFzCC9orlj87Age2JAgX4Fxw43/zRRueyGCAot7QpKKW42nj36TqXomTM20
	5NxY3SIw7atA1gMF/dlF2/HrsxWPuPY6T7JFxFHqoxlVWoiczJ2VZEY22ctXueP11jvfCuej+ft
	MF0hg5vBlQJH3P4XFLrjGJ8SyM2R61BsEnyEMQ8qoTJGy/OEcTIvLmdu7D8wcnV8X8WPHe9HeSZ
	4NS/m5JEesWw3jIrJx++nLxpA6XFByzn0q5g7iqTtsvrmuGkkBDtLV1AO4n5KHPnWVivCym0n/z
	AGTIkNIb2ZUDNkZZ6AwWJiu/t0/nxLpG4bDIQWfB4uKJXlHLNU70T6bFxrRqTO9SiLXwMQBdLYi
	QZ9oVW0y/Dkj1gg376PlnOzsX+RvduNrbjO8vxG03M6TmCvf+ra8qPPqUjlK4kFRIuXv/ZjgRj
X-Received: by 2002:a05:6808:1522:b0:572:d0fb:ae57 with SMTP id
 5614622812f47-583c00d8405mr1367402b6e.28.1797593370515; Fri, 18 Dec 2026
 03:29:30 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120085135.40368-1-dennylin0707@gmail.com>
In-Reply-To: <20261120085135.40368-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:29:19 -0800
X-Gm-Features: Aa3M54pGdWdys9CELva5w9c73IXGg1sfTRkGrcFWxWUcrW2N9a7uo8BZWNbzFQQ
Message-ID: <CAGEkeHfD3Wh3ZacCKA0zWN2XD14MByV-KRQh0W343My7pLnvpw@mail.gmail.com>
Subject: Re: [PATCH v2] sched/psi: Check CAP_SYS_RESOURCE in the initial user namespace
To: hannes@cmpxchg.org
Cc: surenb@google.com, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, cerasuolodomenico@gmail.com, mic@digikod.net, 
	gnoack3000@gmail.com, didtldms2525@jnu.ac.kr, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 12:51 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Unlike capable(), cap_raised() does not check against the initial user
> namespace and does not go through the LSM capable hook. A task that
> creates a user namespace has a full effective set inside it, so an
> unprivileged user gets privileged triggers on /proc/pressure/* and on
> delegated cgroup pressure files: windows that are not a multiple of 2s,
> served by the SCHED_FIFO psimon kthread, which the N*2s rule was meant
> to keep from unprivileged users. LSM policies that deny CAP_SYS_RESOURCE
> are not consulted either.

Johannes, Suren, gentle ping. This has Micka=C3=ABl's Reviewed-by, and it
still applies to next-20261217.

Could this be picked up?

Thanks,
Hungyu
