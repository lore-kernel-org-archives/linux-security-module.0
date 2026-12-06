Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599179;
	b=II1Zm+MYQ+/to7UGh9aVHgWe1k6I7c8DuEIsQzoePWV3AS7wDqXJutNba7GeSJ119VAA
	 EXD6U95a5BM07ich8Xvejb3juVqJs3iRGtR13ntxCF+wWt7j+0eFHYnMt80Ef9z4fm1u2
	 puqtJCFk2ZJYX0tRch13zGzUyXqu1zyNZdYLg56F+Cv/2alef/ikqta7S9bTxq4EpjC1z
	 57o3WyZRcux9nf9diD6JkH/jDXYV3E6KxNkk3Rk/URxrtqKtIsKFhUT2udk8snPddwJZl
	 JDHIa5Z9MsEcIL5oyWjrHNziTvEejsMgN1z8CYYhSXJ5VvW2OqUpMceLEkFVNWgmdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nZDKGV1sl1/1iniCn9PGWPAmEVnpxqsUJHwphLT0cP0=;
	b=XVCql7Qwnn5kFlGsAuXvkvkHzZ7XSAe2EMHZYAXUB636pBcmXyrbwelPgcHyE9MYjBOu
	 FG3a6LxLY51q38Zj00aCoSsbUqLkfOJqVN+IfWOrzGQq+CyXGplIdZntpoUsedXpbrC/S
	 Lg1JVtDS1XJfvpKWmW++N91+YCczyRaN6+YJLpZVd08EWwmjMagQfqvZJK2uBRKhHWGr/
	 N95J4XMzqDvM1qslotvOrsJAoQdBU8EBvtZRK0ppKcs+5cJQedlwQV20iQ3Wvr8ln14rU
	 6UeNIWu9pjCicLe6onjZB49ABnG6Mf4uYD+eFiXf00BRdk7T35rRIRPA4TQPENaVMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GURCFJiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CAF606A31F;
	Sun,  6 Dec 2026 23:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GURCFJiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709B11F0092B;
	Sun,  6 Dec 2026 23:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599179;
	bh=nZDKGV1sl1/1iniCn9PGWPAmEVnpxqsUJHwphLT0cP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GURCFJiEyaIVM3MjTshyxWiFYsFvbS1OUqlh8NNnGDBiAfOqYcsn+FDN7wtkW5WCx
	 CRfhshJR+MHzl2gMlanZvpDvk9rtlJHWW4dFMbf3hch8eXp20wEgTFz0iNy7nLh8Qv
	 agKjZ6khJ5owYHrpmju7UhaidCNRU+jgg6WYDLAoZHlDIw9AJD5kdWTC4jXFqZqdlU
	 TR/zOG4iMxxogYO4KCwkBiSF+T5uWCoas8jmpYt96vMiP8R73O/iJw2G5i6fXU/c0Q
	 sJju/UkGstKqLwPDnZ1cSj/3QplVtr6JjlhlTLrqI+9cbxUm5j8lYRiDnWVOAGJyJe
	 oELcx13zBXKxQ==
Date: Mon, 7 Dec 2026 00:19:34 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: stable@vger.kernel.org, Lee Seong Hyeon <ihopenre@gmail.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH 0/4] landlock: serialize TSYNC without exec_update_lock
Message-ID: <20261207-hobel-westen-hochphase-2378b3cbee8e@brauner>
References: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
 <20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner>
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
In-Reply-To: <20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner>

Great, I managed to send the cover letter but the actual patches aren't
replies to it. Lovely. Sorry about that.
