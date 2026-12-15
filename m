Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363533;
	b=U1JtYPqPpxwnvFIlTju9AE7bqX2MBzX4Cg4KFuPkUEO1Z5MFe4bl6C8SJvdTSBAB5lfT
	 tJXNmfJerBLR+cUOC6knsmqb/purLjoal0YtLFOcGI1xOKXS2ZVYi73ty0m+QiZwTnzGN
	 Sl/EFU+sFFbns0qTNkJVd+fdWmqmXZlu1ufZMi91Is9cjhhZaiH9bFaXMykXt+KJ1zBkj
	 VAKEWpl6F215HUPtKcZKmABZL7Pup9JcX/pOUxoKsbiYXRkocOdMN+Y/wdnX4XhMF70QL
	 JMRocagWCe1j1/jy56aBkK+qa7pKa7F/cmlUdQsHq+LnsiPXUn1tofQgs8dVLkFupJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kjS04UDhCQocPNgSG4OzAxPs/oYlXtU7GjYYrYOxWlM=;
	b=p+ai3kJKyBdlBkg8iyO1tNff1z6EAtrm6JS04n6LP/UjHyekYxVNdkKaDkGpRPow5/Rv
	 ZsKlj2m783iPHEA04cyvOHZ6uMgoKPrWoXOej9szWpBK6OewIQzaNVAMjfg8eKTP94OGW
	 TorXTNAci/QnqUZZQTUAV+2Oj1vCSpCyiNaLKiksUPslGt6DPvTGJznS4NnPNd2Kma19m
	 NWkqUNQyPQjxBI8kBz2U7vStJ2XUTyvtXCSSBfmDb/23IsqssnHY5IqM1liifnRJZLQ5K
	 AEyDCsfRxrF8yKryz/tMaGTVGhsYV42KvRsoWe63ISSv4Yx23OSRiium7rkgGpDX5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgKAKYe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D7D606A32D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgKAKYe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E2E1F0156D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363533;
	bh=kjS04UDhCQocPNgSG4OzAxPs/oYlXtU7GjYYrYOxWlM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=WgKAKYe656SuGEm2GEJ5b97Iqxyd2mE44Ia2WmS97LXKSrzos//B2WwNKTzRPMa/L
	 zM9c9jiONvsBuluNHXnqjgHrWI6X02m7Km/9HMBt5S6+JvnDaKCPlIlU1K817HhL1e
	 JAckjC+RkAiNws8EvkG/RtNhtzS/zMVFrLJzkEMntc/B/AFAyZPWd4nSxO1xbFNVI+
	 vXySyUKLQ03BNa0V7rLnNjAga0EutWxmlMrMffGY/WxbCUmS1pQttPzG+e7AlBLyMt
	 Dz1W5cK8JFuCcCQsu71YMt4PgIOuubAkEWs6z1fhy1IE+EzdBQwkGncb54vfc1e3Fr
	 12fF8kLHm9j2w==
Message-ID: <sashiko-outbox-271358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:52 +0000

Sashiko has finished reviewing this 13-patch series:

- Patch 6: no issues found.
- Patch 1 ("fs: let F_ADD_SEALS seal open files"): 5 potential issues (5
  Medium)
- Patch 2 ("fs: add F_OFD_SEAL_REOPEN"): 3 potential issues (2 Medium, 1
  Low)
- Patch 3 ("fs: add F_OFD_SEAL_FLAGS"): 1 potential issue (1 Medium)
- Patch 4 ("fs: add F_OFD_SEAL_META"): 2 potential issues (1 Medium, 1
  Low)
- Patch 5 ("fs: add F_OFD_SEAL_IOCTL"): 2 potential issues (1 Medium, 1
  Low)
- Patch 7 ("fs: add F_OFD_SEAL_BENEATH"): 5 potential issues (5 Medium)
- Patch 8 ("net: add F_OFD_SEAL_ADDR"): 4 potential issues (3 Medium, 1
  Low)
- Patch 9 ("net: add F_OFD_SEAL_SOCKOPT"): 6 potential issues (1 High, 4
  Medium, 1 Low)
- Patch 10 ("Documentation: describe the seals of open files"): 6
  potential issues (3 Medium, 3 Low)
- Patch 11 ("selftests: test the seals of open files"): 6 potential
  issues (6 Low)
- Patch 12 ("selftests: test F_OFD_SEAL_BENEATH"): 5 potential issues (5
  Low)
- Patch 13 ("selftests: test the seals of sockets"): 7 potential issues
  (7 Low)

Detailed reviews have been sent as separate replies to patches 1-5 and
7-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io
