Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720976;
	b=OCHm+ux4UCgqYgtD+BNMXwK5jA1Nfo5v2Iz43VnQVaQC5dS1C5LsWyF7/DhGDFoJz1/v
	 OMXJ4ZKlMpTaK8toTZ8iyz3Z9fF5q1NZkpvMaHmHNOTYR4Z/8e1T1XXQKztvS8F9jb82N
	 OLNKcqN7DzENyMig30LIyF56l4NewYsh8GUJRlZdjf/c0/hEyRtoGagdR+ujbv1o24tpq
	 0bcmw6fcmLc2d9tQzztFN3exSzON/KlAlIhCbp832nsXr6Spy2rlWQ9k1zxj0XZX+C0C9
	 9sloWx/g8vL6oz3cO5q0nhF65ntTre5wUoy3/NXoptrnbeLpHlpoh6N5lOoDSHEUQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
	b=c5pm6qoEbg++6ebl6Ogjz6769xS48b/kr8AHxrY3SsysymVxCt8KXJFDZMofLTH1iK+o
	 aAMVa+yH4j3QCf0UxUfk6rK4jitLeLgYcQhoOcJtsqvdcqPyQWhgRYRvufGEG2ijXUlW1
	 vY1ZzEMkNjoqdhv25XcIH0Iupwu9ubLR9jpgtqJn0p6J/g9GPYOnKD4NjKNr78Px35BB4
	 VQ2a4LSotACzc87+UmV9m0KbUkY/UKvP3mZVsRuLRiGvjXxdt+oVPhzODt6AsB84gHfRU
	 5lUL3LNZBFfHxmruiYC7t+vkwYQT5REmm+29nptoS4JpoAAo15qQauUPwllsNngeIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=brauner.io;
	spf=pass smtp.mailfrom=brauner.io;
	dkim=pass header.d=brauner.io header.i=@brauner.io header.a=rsa-sha256 header.s=google header.b=PP6pQTlM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A872606A332
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 22:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A872606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brauner.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=brauner.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brauner.io header.i=@brauner.io header.a=rsa-sha256 header.s=google header.b=PP6pQTlM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef5a425c76so260541f8f.1
        for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 14:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brauner.io; s=google; t=1797720974; x=1798325774; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
        b=PP6pQTlMWheiGMOi2T15SVr1a67TdT0mY7wUiKQETKktYKjuTuxvu1B5Rsyt2mT2CX
         TcKN583geVXDO2kvfc8KP8s35RDtIl+MS6T0NAo2iZEDqKk7sjhgE11JXf0lRTgjAXwn
         kfUjhIyymu+NicQu/lrKmSFnM2zX+ECStqtUdopU1i1/6H7X+BlWyElqOdlY7gslIAc4
         lOi+AsVEJ42lpekdqFEtIPiSixK7NMhmZIozN2YTOW98AgWNiR+WlwvBNADHbWgJiHHx
         GN9ILPjvMzWoZAL1JAetlIyRYVI1klKXRL7pbeokxN9P3U7Rsoc1l93xBoSdMWG815Zb
         NaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720974; x=1798325774;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
        b=qTb+TQgc83JpyLquh3wdFbAv4aKJy9vEt+FnWuQmUxppUPLky2+eXrV57l9ULIDIfW
         KLoqjhBdJtbXL0Wj9oaWNolsLqZvA228Yb/8vj5I93D/iYUC1USRxZnow/6Rz/c0Uc+S
         CsJtAPaVndnbfw5LvSmYFQqgacgFWD+Cz+UMMrg+EC+vy86g1SxAiZ3eyO7W8HpCLeKe
         oieLQ8y5OiexV20MX7+tkzKKYg0ZKIP3yMnoa3YiLOxtCCayIub3oNxEym74OGjCH25W
         6ax7UrQNC3NxypM+B4sES9fMSU7nfpUtRDhEBI2viPvs0nv/V9Yd0deu1+fRBkIujHif
         ax4g==
X-Forwarded-Encrypted: i=1; AL+hErG919WjzCNKPy+FCqaTl1gYsDPeDS232kKVNtN2HcNCxX257/9HoOjAGROmIBTthZpddmghteBar6uzZPnwdN2ENwn8S84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHBzqWm3Vh93ntutJfh+7EUh3q2rd97wijdH+vkw5d2lfbNMDG
	JWqTBwQe3eQkUwPUkUmZmhS6qYhHy5243kEZgrfR9Y57qbBdqIU06nlWejRMFhkwOeU=
X-Gm-Gg: AZFdTZeQoxjrVzjx8HiKbFF5bNPxj/ZL7vxoUljamigFNCGmAH8K7WGmYbiK+8KoIzx
	nhS+FJmvN0YEI8QNrCjXtMtTAgDZObLnOql9d7t2rgkXz2WSvLsffGBR8xFLLGRlOTzCjRyn5MG
	DRfE1iUdgGnQR3jDGdZTYdlvy2YilKvJN4XQHIeTu0QjGSYVV12LrgAM9d7ckZFap4l8z2sedqh
	X2f1i6uvpEcRGUDI1No5jWWiEJwueKKhXbBrbTVa9G6QxO6lL8HZfRjs+Ww2/YsziMR97y3WXux
	JULgua42aW0bxk9RIy9j6rpQ1rk0UTJ3jjPIQ2luk1CD/acb+LOblG3vSFxV+IpNfe/fvfcB3Bm
	waYR36FoRxNT6XRalhObvV0uhm7tGLhEQE6YHrDFqO6I17hcg/Tefe7hJX9XoJ9FfL4QTgixBKD
	VrxBfA/zyDFWjR6jvl0MKjmNJmpAO/fpuO7GgG9mKqyHx36qjnVSH1TI9JmVwcwh9INmchBywXP
	Q0NcUNfLmW2UwqV4QIX6kzWs7HXLUgAZ4eifXyucp0PsLv+JDOmZkuC0yqasXwJ+1W95uP5Tvx1
	SsSPNGZVNB+AzFKjPbLAvI882Y5VIPer8AQLqO8qbaO/cg0yLnnI+nZuzLVX24Zyak8zNw==
X-Received: by 2002:a05:600c:6610:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdb28c2582mr51462505e9.19.1797720974254;
        Sat, 19 Dec 2026 14:56:14 -0800 (PST)
Received: from so61 (p4fed3c15.dip0.t-ipconnect.de. [79.237.60.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm5978583f8f.55.2026.12.19.14.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:56:14 -0800 (PST)
Date: Sat, 19 Dec 2026 23:56:13 +0100
From: Christian Brauner <christian@brauner.io>
To: Josef Bacik <josef@bacik.io>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, 
	Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>, 
	Alexander Mikhalitsyn <alex@amutable.com>, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mimi Zohar <zohar@linux.ibm.com>, 
	Christian Brauner <christian@brauner.io>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <20261219-gerne-grabbeigaben-pyjama-ea6152d27298@brauner>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
 <ayMG6nruT+JAv70w@hallyn.com>
 <1797520657.2b5adf290519e3b8@bacik.io>
 <ayQO+N8BCxSszTEG@hallyn.com>
 <1797527289.bdf261c5d0c570de@bacik.io>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1797527289.bdf261c5d0c570de@bacik.io>

On Thu, Dec 17, 2026 at 12:15:54PM -0500, Josef Bacik wrote:
> On Thu, Dec 17, 2026 at 10:34:00AM -0600, Serge E. Hallyn wrote:
> > Is there a mailing list or git tree where the changes for 'isolated user
> > namespaces' have been posted for review?
> 
> Not yet, Alex is still working on them, they're a required pre-requisite
> to the cells work. You'll for sure be cc'ed on it when he sends it out.
> We were hoping to get it out before the holidays but there's weird
> corner cases that we need to get nailed down, so it may not be until
> after the holidays. Getting these random silly fixes out first helps
> keep that series limited to just the feature and not all this prep work
> + the feature. Thanks,

Plus, it's really wonky to just get at the raw value instead of using
the proper helpers.
