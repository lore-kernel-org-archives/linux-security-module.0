Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402063;
	b=BsiVfdwWvQb6V9LfVCrygFQgMh4yw8pgq00ctNWL3BGt8l7lr+RsHQBB1MljCkBrPLTK
	 aWtCOLLNS1E0Ud3PysJtR0uKsuOXopTri/LWotDWM42gQV/2sc+RMXGCxEK24t6zvmfrL
	 O/UeGLcL18IejrxnCSyOJM9b2BlYJARm8IH+BDhUfU1nP+c2KaRp450To9zegS9myHBV0
	 6OsfGxxjfvgm9eBOSm5qBmmiuUdCXlBFG9R9lnD+Q630Lzx6cGg2BKp8zD66me87+7HBW
	 KnYBgDAuGMB7xaAt+IN7tP7PBswUZgNGhAe5XjpyuKb5tckJPFCmNojG7fQ0MTq0L6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
	b=3gVGtzeiL9RwiS518PYuxpicTga+Vu9t9T9FpAsuaJ/Hm+wBM1OAjcGO/SuuFRAAXRMl
	 3LoJ+qe+0cO1Y8DAja+arNzsuPHQh5Bmpk5Ep5rGpXwngL39ZEray8vjMwtlilxR1ZxlJ
	 5KRxV98+HX6FFV5UApWerGw2vLt56mtV19qijotteynWh+GnTQL9nTfzmqhkCxTRz3meq
	 no8+Bf0wDPMV+MY0ngqMzbf/Y3EQwDzfP0wxFpf2JtK0u1OEYFt87pWgPujEkMtYrHf5S
	 EaQJ3LsGTJ5CgtKjy4PrZneyyS4WGNOW0TwUeK5adFQ2cV73JG/UEpc0o8pGuTKv7Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50046606A32D
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50046606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso886913f8f.1
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402062; x=1797006862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=eU1jGhlQLD1j80+AH5iJeneVsyPdu2oHEOPItv3tFTZ5TWK6dMtgvpSbHQbAldLI4y
         gsvvMqI5G353YuJfQisEV24i3ug/1f3la6ONBWsadYS3Tg4oynikTEywfMauhNuaQOhI
         2yq9j4SgaMEd/b2vNO3wtFI3faWinOcIrjCTsqNp4h6pnICqzNoRyakQJCGJmiVpFTCK
         xVhe+ldM7SKrbxWRXuDfAxmknRQ6lxsBUw71sPLQilhd7L1fGkX3oMORzZZjG3hlcVSD
         mbanAr0bbpvAPjJbI0xGnr7R0+vpneYut/EbD8+Y2dVDLo2NdK761uREZk8xzI9wieu1
         Hd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402062; x=1797006862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=tKWxG8KpYKIxJzmULeAUo2rnEvmzIAAkJcsYp2UDajTOTYhBF5oX17amMb/QXCqRdk
         vQ+0mJtL0moLpEz9YlLFbP9S4xCHf8Y5H8o7Yv2tNYY4yYbd5KPJlWhffJiUMGcC1LHa
         nwzyaBDJh82tmotEdyj/3XmU+/ZrkHnq7bxSYlRo5oTsyx9FmiRGqtt//DX/NVDPHu5Z
         PUsHSLkl23JX4hdao/ldbzJFMEHr+Va8ElInd2HYs2598gCU3qVKAWx97Ef7hkm8e9U4
         Vz1GkhlteebU7STG7lhcUb4jOJ8ETuQiZkxm7hQYnac+tZLpGn8Btuw+zvo8iMJd8aLC
         McHg==
X-Forwarded-Encrypted: i=1; AL+hErFMGSMIqa/LtTJdeVZD7Yqut65ZzS8l1LZnNTrdTcLInBZV5+0nTCC9EX4FuMNJS8w1tEsbEC7COufVa2j+jm1AHNo8oaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH/PqUcQxaE+4JNAgkujLX0n20pYVyJq1FE7S0zcXzmvJJmiK8
	WB9sUR9coEW+VYlYpJTxs8DjtyXPEJ9AHxYiJVlHlGgLa1xbYTZHELfv
X-Gm-Gg: AZFdTZcB2nEtQOoIV+kWP3opYnZH1JcCfzoHvTDAK17xIXCV7jgZt3lVnEGK6phHMYP
	HYDuFZhVt/0Tny1KEs5Il3/4PwPUlW1qWOl1j4leXpWbnwxvCaWdXJfIcXIQm/t6gVrK0kHp0rB
	vS1evXMjliMX6zZVM12Ntku0uFLBJr/N7d4UXPjdZqevWPjLexj+znhUc42+j4a6s905LrnLx0l
	Wtju6TNyzT4I530VcZJa54CBGSGRwthkPE4Ohk1q4s4YO/oQuJKC5XGil6Wf/YLdZ8py5HSgREy
	ie/bnB33VyGaTOH5OkIvKxllkH+B4TANpiZUdk1T9tj3+IvnoYO53hCGO4V9hGARVxKHnV32ya4
	p5219lN2X8j8dgbxM7yKsqAO55Qeze1CjkL42g/jMdWKlDF25f9wGqK/y2f/NibX3c8R+D2umbq
	fPCySUasKVlKLlzZZZ+VNGi3mxu6p6dZUNSAJKJtPnT/lFxBW9Ah8scTWsqqX9nK47c6WNIP3G4
	0DfmJDjXh1Npju8k2ZMXSoql1MSi9aQ3S49DjowVprTLAwtrV+UTsyW2B7W9g9dp+JW509TCXA5
	boFghCZOYpKmazKA68zPsVSmtNKMZWKyCQ4=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr4848430f8f.0.1796402061444;
        Fri, 04 Dec 2026 08:34:21 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:3cac:bfe6:82fe:6d6b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6312570f8f.36.2026.12.04.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:34:20 -0800 (PST)
From: luca.boccassi@gmail.com
To: paul@paul-moore.com
Cc: andrii@kernel.org,
	ast@kernel.org,
	bpf@vger.kernel.org,
	casey@schaufler-ca.com,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	gnoack@google.com,
	haoluo@google.com,
	jmorris@namei.org,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	kuni1840@gmail.com,
	kuniyu@google.com,
	linux-security-module@vger.kernel.org,
	martin.lau@linux.dev,
	memxor@gmail.com,
	mic@digikod.net,
	netdev@vger.kernel.org,
	omosnace@redhat.com,
	sdf@fomichev.me,
	selinux@vger.kernel.org,
	serge@hallyn.com,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	yonghong.song@linux.dev,
	brauner@kernel.org
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter SCM_RIGHTS at sendmsg()
Date: Fri,  4 Dec 2026 16:34:05 +0000
Message-ID: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kuniyuki,

Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Thanks
