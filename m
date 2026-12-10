Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866255;
	b=rloB3P5jYVK/m472wz2Ko9keTMFPjqHhB1Wg8CnfaNX4ZRkw3KhTXchhEBEdBVPt3oxm
	 VKwTldZ6jGUbXBCRzlEOuIcZ6pQGmfLhns+F30JRmA6XkcNtMpuWJUN4vi2GrPyGrBulF
	 3pWd1uSiBLzuKa7rCH8cA3NOgBiMYEpMtqFsqHDTHr810OXDKuL2SV30jE0aaWQK6VV3P
	 HpZAXau1et0bO1Y21WpG524KLyYp7QCTDZFMqgdaODpN7LlfGK2dOzn2hKJ4tPL4c22EE
	 tLW/U/fWHGd54Kkwdp61yOJFyNtxEfGJWR5c97NqXdq7FSh5mjVvE87BsvLdOAq5F5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=1dd2i6UiW7cxgG8m8oeuns8ljluJbz5WnCyPN9YG+Lk=;
	b=ew3VvuhHnVTphWfbsjm+bWYuhBRUjG7X0sfTopuU7Tk+4FRjkxPzsp6nxkPVqOS9goQi
	 ZLW3PSkfJcoC3BOeE5YNxuiQBuxFV22HK1FT6SdjSoEBcJxkHtCFU0neOLxoVt6EBFUMy
	 F2k7uDkEU+3paIvXyC3D6lnt60nClZN09j/yZ2ssPa+rC4w+9VZR35wAt0euflkB9PcUl
	 UZoSwhEbRfE+eI0Eh4IRRLPINX/V+LclYtvqUN/QTDidsKlCAA/HlwfVawGpdXstOxqlP
	 5ygIN2lwREq5kIk34KlxpJbmvWRKK6w0CHx2my3Xj/EsSD+3tg/i8ZtfoFBhYTY3P0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="ne99a/+V";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CB606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ne99a/+V
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LuvfS1528066
	for <linux-security-module@vger.kernel.org>; Wed, 9 Dec 2026 17:30:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=1dd2i6UiW
	7cxgG8m8oeuns8ljluJbz5WnCyPN9YG+Lk=; b=ne99a/+Vksfa9yEdHzpb6yZ7b
	hF7sFjne6t+OVZaNcvsj0miLYNosK7sHqiY1fAgLPdJyjyg/xoe3EY2pYkGBOJoa
	x0MF+hKCEOqaHPmDWAuc3TNLlKfWS1R26Im5QOY8Lj/KJwBWSPJkZIzbdo+BLz8Q
	y5rzBT//QZpak/M6c0pyoEg/aOapyLdhdZrIhnUgDR8Ze6eF8FWpMSWUyqJdGSVa
	2BFfS2GU4/rMiJI4AZzY4uV9TM6AQxR31Ev12cGlWcZms4dFnupcqR6wY/0Lwj9m
	9RG7yX8YxhcsUGNx39W05e2bn4QDP/s1hSaq6ySVJk00VkCxW4GCJcDLalBMQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6t7ysg-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:30:53 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:52 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 78B8431229896; Wed,  9 Dec 2026 17:30:51 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 0/2] keys: apply keyring restrictions to request links; preserve user key expiry on update
Date: Wed, 9 Dec 2026 17:30:44 -0800
Message-ID: <20261210013046.3454551-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-GUID: 9I4fI0xi8dG2e-ItVgefrFcEP24Pa4Mj
X-Proofpoint-ORIG-GUID: 9I4fI0xi8dG2e-ItVgefrFcEP24Pa4Mj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX8SoS3S18nOMl
 DXANzKWVsM8nurtSvbCPvnm9DqTiAAWl29rEY2qswjxKVF+ZNJT/C769rqM/JuQb7vpTE/YPmsv
 +LMV823N9hoKiI6cT7Sa4udwqaj3mbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXx7Q9PyVXjAaA
 UJnguq7piVsG2C+2tGesSg2pdvqB7leEJiTsXGALi3L3JC8+gcmTmvr0Eq8n8G3pTqWxy8+jFW7
 ESE4ClykJTZUIV7oNlLwXiVWWGfBm7UsBaTxL+rVEGsF4qZt1/P5hLNyXjyRYoqm3eMkon81hSy
 ny7yE3lJsNPkkkKR2utHRLgpsI7WcDlPyJ6+JPlZp59Q0X0W5HSEHQfg6e+3HHIZCsjnt/0dhlG
 U7UlOHYqfAlkVt9QO6Q0g/F2pM4qLexOQeYbZMfMQ88T8QS6yONsVtKULPJLU19kPtlFYcLESmi
 0z78CYmfPMBO9SZ0Nk1KaxgNpc7vkdADeHHFpvaW0Fb0s/nsuVCsVKK10sp7VsYwskZCBAFvY+k
 fU69bixwsYScbrx9wAsS0w9HfMMy3dPFcg9ORqMGAI+PZNQjcQbWiIg2R6tcfuqKJyw5Avq5G6U
 ZXQ+Nusr+akMWbG2uWA==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b1a00cd cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=hNxiI4OvvDQDUYbnC9EA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Two small fixes in the keys subsystem, found by reading security/keys aga=
inst
the current tree and confirmed with user-space reproducers (sent to the
maintainers separately, not to the lists). Neither needs a capability; bo=
th
need Write on a key object the caller does not own, so they are
authorization-boundary fixes inside the keyring sharing model rather than
privilege escalation.

REQUEST CONSTRUCTION IGNORES KEYRING RESTRICTIONS
Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 5ac7eace2d00.
Description: A request-key construction publishes an uninstantiated key i=
n
its destination without applying that keyring's restriction. A write-only
delegate can therefore replace matching protected content in a deny-all r=
ing
with a negative key when the upcall fails. The restriction blocks an ordi=
nary
addition of the same key.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on the keyring and its serial. The o=
wner
has restricted that ring. No capability is needed and only CONFIG_KEYS is
required.
Suspected location: security/keys/request_key.c:construct_alloc_key().
Proposed fix: the separate request-link patch checks the restriction unde=
r
the keyring semaphore before publishing either a new or duplicate key.
Mitigation: Do not delegate Write on restricted keyrings until the fix is
applied; ring owners can unlink an unexpected negative construction resul=
t.

USER AND LOGON UPDATES CLEAR FINITE EXPIRY
Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 1da177e4c3f4.
Description: KEYCTL_UPDATE starts with an infinite preparsed expiry and
user_update() copies it to user and logon keys. A write-only delegate can=
 make
a finite key permanent while direct KEYCTL_SET_TIMEOUT remains denied bec=
ause
the delegate lacks Setattr.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on a known finite user or logon key.
The update must precede expiry. No capability is needed and only CONFIG_K=
EYS
is required.
Suspected location: security/keys/user_defined.c:user_update().
Proposed fix: the separate expiry patch retains a positive key's expiry w=
hen
the preparse operation did not supply a finite replacement.
Mitigation: Do not delegate Write on lifetime-limited user or logon keys =
to
code that must not extend their lifetime; rotate or revoke affected keys.

James Burton (2):
  keys: Check keyring restrictions for request links
  keys: Preserve user key expiry across updates

 security/keys/internal.h     |  1 +
 security/keys/keyring.c      |  2 +-
 security/keys/request_key.c  | 10 ++++++++--
 security/keys/user_defined.c |  8 ++++++--
 4 files changed, 16 insertions(+), 5 deletions(-)

--=20
2.53.1


