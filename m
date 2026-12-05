Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432857;
	b=BJUxcJ12xZGdhIF2e8yKHoKw8KTLY1Aq0gmpvUla9FOj0TkZ+XEljJ/O7L/VrKWjFHgA
	 IbAwiHEVj2qY7HN1h17iCehcOH8q+yvfJwOqt5pEBT/dO5GAU1eCKBizsDXNX310dwlLq
	 uj0tOM7e5fpa13J2Q/fzhQaa/SjpPCjviWUVcBePDWXamsXO8DzoIVfCXZs4DaoY0IWoY
	 9oz+N31UGqE/WzxydWtKNPWDuI1VKAXy3pJt5/8UzY8YplMNsLS+5MdFmmIwpZy6nuiXj
	 xyqTNF/mkWBSOXqpUon9ump25Z++rFCcIQk9vgsDWdSgsCjnlThAY1EHK2LTS2Ox+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
	b=p5z7Xbw9eTfn5CZfg3BXgxGlCVtOv2kacBNN/MTqXyBDPslEWE7yUnskHrBj2gD+GY+k
	 0knX4uwe2/dSIgPylC1YO3bl2ioeKtJ9/bg/xVfMAp6wSNxfwvNFFTA8JK2VfAMWmmKKP
	 QVBQh3b+8TNpsu6XxviFGvk52m9qvDFW211e9qZfENf3poqeFPVcX2G39zVH5pCZN+Eb3
	 zf0suKZaIpE7N8CVLC4zuIBTZHRBZq+9cDLImbX7zyt+Wc0LRFjEbg3shrWSbeMfzsc3f
	 o20S98e/apwR4JC3ykZoUWkn4Gv8+9NlKMI79pnD4iFMBp6h7ScHm27MZf+mAnsbFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601BF606A32F
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1350093a91.1
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796432857; x=1797037657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=K6eugZqlMyV4Pnz4420FvsJkus1p9yPOcXKqsT4A75jaLE5L1XIjzGmsJaJTRIb9U2
         QgaMylIGHhG/plirByQtCowMITkwj7pnrPDpsondp+tFYvz98cDyeYvxPj6QuS3CX1U6
         MQXd71Kqhn0DTw+9vUKlxL+R2SvMVv7GXoaM8qUi+brvPywS2E8xNQ5fAHk0GR8S4/DJ
         NSJkZY/9AqgT6JWB3SOfVxAWJciu36oU7oJmgBI4Jdkfk5N1yCQMPln7c+S+DD+XFuJ0
         dA+/1aQMJYSVv7PCoIL6QMWa3QOhkSCuPbaTQfQsDefsKA8hVd2wCKFFItWZM5QrNd2N
         3ghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432857; x=1797037657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=0+Fz6CByhaLsl/qOR2qX488PPGGEivyfrldgpn/JzqCx9K2VFFb9dcGJRxaTUxr6zQ
         SAMi1QVgLkVgWAxFcLx6kuMy+/X1ZYhHv/l3bkhxtcote7XpSEezPlOqXPrRfIejcElY
         yqvFYNItOUn/yzJTLNQLbSfD7aOIhl1x5AEi4HYCAfGpt6oIHkMw45gwEWnI+bVt/Yhe
         gH4xa427hWZlpygCetnWKVwuu9ql4+xriT0gINoHA9n0vUu4dzqZry5MbggbjKFBxeYp
         07ZcMWVLFrIvYHNXm1AKvgQZ6nB4RvYJ0+QiQRC2tCkHwHShFKeOtP4ss8QMj+kJYRGF
         pCgQ==
X-Forwarded-Encrypted: i=1; AL+hErFs/lIknCexNX+ZJgHc4H8lF+sc60q5onbBrtxY61uXaTE7UTdducUF+tAnudKmgVIja9JHEDvUJCpUtHr4OkG+HF32n/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKWL2CZHMuB8uo6OgDtQ43x89sr2wyoXXIRe09QTQr8DbVKlMr
	TmaYAs41NdL74GwXiXJmaC3POdWAJWMqBwvanwmAOuKu/wo6jh7WCvqHFQvtttD/cRHBVNoZTU2
	K91lSnQ==
X-Received: from pjbcp19.prod.google.com ([2002:a17:90a:fb93:b0:3b1:81f8:3b10])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:45:b0:3ae:6fda:78b1
 with SMTP id 98e67ed59e1d1-3b5e0698daemr2918303a91.43.1796432856122; Fri, 04
 Dec 2026 17:07:36 -0800 (PST)
Date: Sat, 5 Dec 2026 10:07:35 +0900
In-Reply-To: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
Message-ID: <axNi4aU78yaigWx-@google.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: luca.boccassi@gmail.com
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> Hi Kuniyuki,
> 
> Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Hmmm ... ??

I remember Christian and Lennart didn't want the filtering
capability with BPF and rather preferred just a socket option
for all or nothing.

What has been changed then ?  Any context ?
