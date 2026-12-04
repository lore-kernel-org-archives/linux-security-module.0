Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383177;
	b=Cx8zx2y1D/8crLY4wMcKPwSoeV6Ke/7dJK6fhH+UjuWPA82HiB6rApVdYL4WrD5Vhmyz
	 snz1klTXS4DhB/xtw0apj6bcNClRCUaIz9TD34Sad1RhlHFQyrj1SExpFw0eCqYSmh095
	 R5eOqHa4yoQbJk37rA3eg3JimcAUlmVXXq3KAAv43enEFZyqScnIJLvLDCSHvqakKpO/a
	 /E7UcMfKBF9PEwn4Jk9Ma2ejiD9scDWoNntBwNcXhB7KlEqEVvnFm+TNZrW/AOqJ7R0TB
	 WCGy7NHlgKkgRoY8ujpcx/n5qlA0aEoiO0M7gxKwiLN8bTVuEIL1bEpqN6MrIqZCGow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
	b=wDNSqa8Iny8+Df4BVW0JFHmkGYE+RvVDgBGaD795ZGRPciWWRE/pniVbfbHFFOydrQQf
	 OiySVMyCVGdcFNERLKq2byS5ooR1ha53zKrSHe4SUqyLX4p8A58Y1THz4s8kw/rBz14aX
	 HYhS8GOhNAkPOmjgQ+sx69SZZD9MUjd1kM12Usi59yg06XzInvg62SCL1LcfLg73A+OW8
	 saw5tIVmhzfiPkU+NbZUn/a5aMqhps1wWj1EAnknmXoM0EegQVY3VGhGcNtqxvGC6bjr3
	 26Qas5kjGChpxisS3pzCqda53kh2OZ+AY5nxSD3S1qg4yQL9s05X0eWFj4ZGxqbyVRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCu+MaHZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CD1606A32F
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 11:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CD1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCu+MaHZ
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so160761eaf.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 03:19:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383176; cv=none;
        d=google.com; s=arc-20260327;
        b=FJ5DoE+0CciB1PE0LEVXTDdipsOfbc0cIpASih5lQwkFBjtNwCuVfHj5DFBFbgLpwo
         OpOW7YcYVOAaf5HchcDAGbn2lcSTX42R/TxmY/Qnrq1V8OGx6o98jGdjuMtykuq4PABF
         qEkNr2nhEhxDkBmVrAyQgzvunonVDDxpVY735i9Eb5B8hhX4ba46FOko3qCo0yzghUAf
         +CXF1pcAhcgwPUOcT/TqHfFdA2CCe4jlaC7gzfiwNLk86fL4lwLre1D/gjLY17qryU2R
         oodc4HiTJ6BpW/n6onZflgW6aVQWMDaHMvk6FIBWb8E4qF079dOUxEulSwYPx2yVSgwU
         295Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        fh=gTaWMJhO26ew8yNNYkQqdM4WBjuD+UkuRj+nXI5NMzs=;
        b=Frdjql5cN72LZnLiclfqIDJ6SlnWr35yYKHspUL+NsnciTOUyivy4NSsreQZPnhuVl
         wlZIhxfsjSDczX+0RtqltIjqer/j4rai76v0108n8WE8NcKQEWY46xj8ZhAfZnHO3tBU
         KBJmVnf7OGBgAoFqBUNFFoMxdQrghr14/Z4vleBn75V5LLdVYc+9lrSBgSEr4hG0KK2d
         Vq+09z4sj9ozzpkwuNoqP3597KSxRoSy41Nwley0hdLqGTc1oLFAWyt0LQ/Wvnv8nhMX
         oDUrEnMZvZNJiWkf+Kt8JiYN7cgC5ydCxMcNKkYhGLkqO7+n5i7nokIhmpF/HUJm/R3G
         LOdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383176; x=1796987976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        b=qCu+MaHZVyQD6FVlbnhN3LKyPJZUiBhBZu/mUAwH2SACXY41fTKUf/4OdN0SxOwWmw
         +1bCTYM3MBgTVjD8YiE174pX7qQZIHUkM4857BXOk5fW7idO/vwGGXn9DEuEJ8H58gGc
         JuErHpRi3D/gayQQPIycM6MOO3gXX9QRdkHNejamZLO4LnDfY2S9YCeeXb+OQ7NZBjPf
         K0RfO/x5b9zMCBf4hRZO0obAi+2anmpTN+MeU/YT3MH6mjbCX2vri2WVEN2yyDnqf7Ce
         mpfUUcgFYmqnwCnnWbkuRdwsCeKBOkWfoMpSXs2egNbKo4ntW8tk1TICY2QWzHZTkycG
         Bdng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383176; x=1796987976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        b=pRWKMDVTgJYwOE7GciTseY7dehzKyQ5/dDgAY4280V/AS+SScGFAS93DjQLQM3uAAC
         yHCjGmDhgDTpLzTFD1K2XvfHEEdwKDJXT3XW5Q3jaVmZBRoaYM8mJ7WMdQ//lcag7+zf
         /VgdrQNToHwikCTrqWsF0J77iZ23MRPxVgaqz6/RuTGe5mlhb/EPMuywWMC7ljEfybXQ
         7vnvwPDIL975b5+JkPMxL3HNCVRwGab14neod0zOwCzEA+XSMjjLeUT/bUtFH+Dp0T7o
         uDUwzRDk21qqKybzMk1V222UWXv77b9cHQhMWSHXAK1xL8lWBLI1B1862tGqDCcvpHZS
         j6Dg==
X-Forwarded-Encrypted: i=1; AL+hErFVg23o7BBC9v0Z/k+L3XFDTNmf5LWaFD4racDEBpHX3OJYsYGgXsZWK2fdL/d4el25zEj7CbCyIPJ+0/9Dk9jb3M4i+HM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3e/gkSZfsKR0a0KdyhoL8iYDlOE0Kf3woN6qLIV5Qmuw/t1wI
	+N8BZyuQ74noHNxBx8gok48sarKTmWIcQdubnL7J7yJpTMtVCSPxpgnxpT2E/Whbld2bFOt/PxZ
	6VcQZcPHHHMXi9ASneRRKr9z/97jvcFg=
X-Gm-Gg: AZFdTZfHsrnJ0qCEbjPiQy6tAmIK2ApMuK7g5TEj1FdtgmEEaxLqxL7Wq+aEJuIel2Q
	ModQUPdXHw3KHQpy5ivRr35WEGPA0srDp4W7/fjMBeZyUSHulFqNKJ8QBInbWaaTym9iKgNPjN1
	8DEXbNxQhuvadMP8QIMghDG42M0xPF9DVYuqcSew9PWg9eD4G09HbUevXSGuoQ29M788/S93pYT
	KW6epe5/8FJKhwIQuynPkuMkt/rpbHrA8zgFgWfNiEZmr71yhgKRuDpa9aZ+QYHAjWjlueuSChI
	O/JyBwVvoFpwrzXayQPkGBG2aqJdydYIe0ufYadFeHWoQv/IxvirCbpgRsxLYV2sIhA4OwHNqIE
	4vUFNIIl9bTXHTgXN3vYuejg2HYpKzyWivxaVHvxpy9FKbamI28eAdoRJCgQo7DRnImch0xBbrq
	LYEbzp3WEPtODuRT+EOB9y5AAZxRILNGjCvTGSSeZNtUlshkI1/f0YAw==
X-Received: by 2002:a05:6820:c7ce:b0:71a:f121:3f7b with SMTP id
 006d021491bc7-71bf208f59cmr942885eaf.68.1796383175699; Fri, 04 Dec 2026
 03:19:35 -0800 (PST)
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
Date: Fri, 4 Dec 2026 03:19:24 -0800
X-Gm-Features: Aa3M54r6VeVDfvytO2QROs50svBbETlt9UIAKY0Tlh3-mYMaQqRVBOHFRYEivLw
Message-ID: <CAGEkeHcWN-gpMszvS2srcsSN4yVjdP=5S1f1Fhwzt7NLYgyn8w@mail.gmail.com>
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
> to keep from unprivileged users.

Johannes, Suren, gentle ping. This has Micka=C3=ABl's Reviewed-by and
Tested-by from Micka=C3=ABl and Sieun, and it still applies cleanly to
tip/sched/core. Could you take a look?

Thanks,
Hungyu
