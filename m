Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538933;
	b=NAsBWy9Y7MxNOcP9dtCiXqHqQVYx2rMr1C3uMeFzSz40dx93CG2mraKHFJJiCRnBZmCC
	 xg23m/tKf0lsdKqhCGLk1ZB3MkRqpF6EOqZHy3IgQdink4Xk5hW10PkGj2f9Ug1dUgKMH
	 OkUOFC8cDirHCFtt0+T2ofydQkxPpt8GRU9/i6ZGCAdBnwaMBjXToxHPIhV4HVIgA9YcG
	 RRHorlXqsQ4wicUJc0tXP+yY3Esg9H1He0Wgxnq/36ODSIfwOdFtz5z3SFoG3iGaL5uCv
	 ItK4a8ZABVyyYCemU/K35Wl85/tR8vuOYYKQXPlit6JY0T5MR74ou2mSdYcx/JU7TrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZiCIQWjcRIVrkepYactOAzbSsyTtNVLHxYAysip94es=;
	b=YykX4GwKOt8gI44YSSekor80RHH98UQCtJ/Bp1vh4BL0MKqOKbNlI2HygFoBnmDWiU6D
	 luLHsnsPifB1Yq213xroHWXk/Jbulm7seWDzooSKaV8Alo4gB4wgo/QOCHh7222ZWKGin
	 MudPlnlFhwYzbK3EXkBhowg32ujzoQvCkP61abu64Uckefnxd15PsxFsGhFx0HsJH2ozS
	 UsVKxbEbPnzo/zcb2prInlI1KzvQLKkU9jL7h0O2AlrLI2KSg3zTT/8Wd8N/+wqNtDNsT
	 9qjQm9splKpYWbRo05UZff4KXBbUJoa9DoM5Ob8Lchd0a/hbfuh/MaEhQvO+/qfjosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8++UiQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41588606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 20:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8++UiQn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7921F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 20:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538932;
	bh=ZiCIQWjcRIVrkepYactOAzbSsyTtNVLHxYAysip94es=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=E8++UiQn7te3XIrMRAPyjIqd/yEXg1WXtkGxerXCKm8uy+0QXqsvbwmGxSDmQzD+i
	 ubcPDSNBcU1RAIJ8tp0zY/0+WY5nkDl/L9aZ+TSCv8NZpIpG95ZYPyondhbScK0V2D
	 xsbkUGQJ+B1wSwg77Xcx2h9hMjsoC6t8SsWAncHuasJo3rsQpM+k87mz0SuPWjvDi6
	 nE897GvyFqnH7zjmx3dSzu2eQLuvh9XoRgyw68TRSnhgvdVlJB9iw8NqmutonhY4M1
	 66TQONpB0s+lgaW1cplBpKKW/DsrU2gpdi9a48Xs6RGK/07pZFF2NxGzDvsTrZ/N5v
	 RbytEB6ycDE7A==
Message-ID: <sashiko-outbox-276176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:22:11 +0000

Sashiko has finished reviewing this 15-patch series:

- Patch 7: no issues found.
- Patch 1 ("cred: add a cookie for the process"): 1 potential issue (1
  Low)
- Patch 2 ("fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS"): 4 potential
  issues (4 Medium)
- Patch 3 ("fs: add F_OFD_SEAL_REOPEN"): 4 potential issues (3 Medium, 1
  Low)
- Patch 4 ("fs: add F_OFD_SEAL_FLAGS"): 4 potential issues (3 Medium, 1
  Low)
- Patch 5 ("fs: add F_OFD_SEAL_META"): 2 potential issues (2 Medium)
- Patch 6 ("fs: add F_OFD_SEAL_IOCTL"): 1 potential issue (1 Medium)
- Patch 8 ("fs: add F_OFD_SEAL_BENEATH"): 4 potential issues (4 Medium)
- Patch 9 ("net: add F_OFD_SEAL_ADDR"): 4 potential issues (3 Medium, 1
  Low)
- Patch 10 ("net: add F_OFD_SEAL_SOCKOPT"): 3 potential issues (2
  Medium, 1 Low)
- Patch 11 ("fs: add F_OFD_SEAL_ALL"): 1 potential issue (1 Medium)
- Patch 12 ("Documentation: describe the seals of open files"): 4
  potential issues (4 Medium)
- Patch 13 ("selftests: test the seals of open files"): 7 potential
  issues (7 Low)
- Patch 14 ("selftests: test F_OFD_SEAL_BENEATH"): 8 potential issues (8
  Low)
- Patch 15 ("selftests: test the seals of sockets"): 9 potential issues
  (1 Medium, 8 Low)

Detailed reviews have been sent as separate replies to patches 1-6 and
8-15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io
