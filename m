Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743767;
	b=4/mA+3b68EfKXXykAlfYyvrDbAzqFuLtXvw8N0UQO47+mmpWv/1WcXZZ03prHvuMog1I
	 QWntgP1iJUdu3b1gjRmDn/27r7arjh8DX8fSNefBkmiH+xH+S8rRaRtrSo4KeUrXw/iA1
	 E7doBE1UqOyK+GXxiRGGoH4gYlhR2O2uLwje+ArZ1EhDK1hDWWzg+T68ECmvbXk9bNHxB
	 bso8wdBYAABn7ri3JprReFDLcpHJAlcv+gun2jFSBR0w5tFs8CyZzvXAHNyQDlCMYQffa
	 pszrNCzVZkFDBacpohk9JLPhhfChdZvrAlzt6iW1a/v+9zG/4xYyAA3URQJ96FCJIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKC35hGh0LQCtZAQGo4ifm/Mlqrumx3matAddXYh3fg=;
	b=zg/4JRiiXq5bd/8Ty2PwJai3BRUYq5M6GpqtGq31viEK89PCYpl2jxIW9LNxKQZONO4b
	 uROk26kROAQRFNWyPUHw1uN7iEEEpWjrkhrIVpZQ48G7fr966u6bQ8D3yU82KK3Sa++s9
	 +rUTnLZkdzddZdx++XyB4snOpnG0sy1zEFDJhRS0Z7FoCRqQJ9nXpHEA/TEkzt+XwnBpY
	 1YxYDEZ3DBGkB3ZpUqKs7osbt1y5XLo8QHdKI06jGuM7ycvMNcxBv7HeTHYb+YOp+jRhn
	 X2hu7M30hfqjYNMvnwnjUpChiX4ua6hfaFJx3EntZqcripZ9Sck944AkNk+abwf2QQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8ACyAsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B817E606A336
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 15:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8ACyAsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DAA01F00936
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 15:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743767;
	bh=OKC35hGh0LQCtZAQGo4ifm/Mlqrumx3matAddXYh3fg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Z8ACyAsPZ3GE8tBlOciRsjjtcmLKgt/c/gUK6XnLbYXgQOuVb19vutJ4wjoMacTAN
	 2UdRHmZl6H8NmSaoynaN6YSLNU0lWwxsLLmbvnpLcPJx6ic1tX5lhGNYCo4tYdrof8
	 ao2JEiqWdnolEEYrV7hMc79ypKKar8hmIM47dBCzKtkrvtY5m05EUPEkEaEfAYoESN
	 GLIFqanusZ8dza4nnkDOvw42rSFhCjpAkEBTK7kqrWvis/4wso7hg/vzZKrAi0uwSV
	 ppBYE9oEEgwjApA6ncD3YbqNNWsBGLImly+UJULb34Gq10AbZC2KHBdknSLacrosQF
	 DdJLvLxfGCCuw==
Message-ID: <sashiko-outbox-256902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:29:27 +0000

Sashiko has finished reviewing this 30-patch series:

- Patches 1-3, 6, 8-10, 12-16, 18-21, 23, 24, 26, 27, and 29: no issues
  found.
- Patch 4 ("mount: Enforce mount_too_revealing() for foreign mntns"): 2
  potential issues (2 Medium)
- Patch 5 ("mount: Support MOVE_MOUNT_T_MNTNS in move_mount()"): 1
  potential issue (1 High)
- Patch 7 ("mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 11 ("security: Add namespace_use hook"): 2 potential issues (1
  Medium, 1 Low)
- Patch 17 ("runfd: Add RUNFD_GET_NSFD ioctl"): 1 potential issue (1
  Medium)
- Patch 22 ("fs: Support FSCONFIG_SET_RUNFD in fsconfig()"): 1 potential
  issue (1 Low)
- Patch 25 ("security: Mediate run creation and entry"): 1 potential
  issue (1 Low)
- Patch 28 ("selftests/runfd: A model-based kselftest"): 6 potential
  issues (6 Low)
- Patch 30: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 4, 5, 7,
11, 17, 22, 25, and 28.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org
