Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037416;
	b=sthwbXq6ugeH+BGokoRlZLH5yYc4z3Bx8u/UosrNzFGU9XXr+dtK7KufyHUz6hSA3vay
	 ZUbFx7pwpGUw1MsgallLMQKlWYMdk32UacnIW4jY28zUL2QN5IK52DjYylTeEvcAoQ+9m
	 DFOKXzy7EE5Ylk5s1nB+hLFsd4hE+OrKMbpmBHulFrvhYudR/86Vjx9q/8zTN8mvzHz9z
	 BLkzUrtL2gAGc4lqIAqnIKVJBqqmDqt/+WAgXjAv+lifhHbkfNWkEcGCV/318CsY5tk1o
	 a9dteCloOoWRhH5VYlAsEM1k9PDqvshVv5Bj8o05XNDojLKdL/4mnyUVgXaNIF5QZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TY0J+76tdM+UFxSTtGFnMEMcTnAPqrDeUpiHeNHgYBo=;
	b=DIJtJdpyrATbzSZKslO9k8N2JAOT3bPIj0Ha9nYGFaNPE/6iSC5zSvUe0yYwqK/ZRuOD
	 E6BFqQm8ru5ATDdYpMF8+0DKBplk00cRq7SV3PnPwz1EQKGtYMM/ROpwG1p+o/CzzYkZG
	 2NZO99WhPQGN9BE+s3Ai1fFh53HpV+9sDn0i8KTS/V4V5l880VhffgABpi/4QOI6T2X3d
	 JC4ADJAz53LgXeCBV4l4Kg071Qm5ZoqzhnJXNzWqk7x9uX8M3D6a11FhtvR/7r3zzGnvN
	 yYTnq9PHYLm+R6UxJ7FW3uei4ZVcpDlH7ZkQHHqCb0GEcxNAT8d6tJQ5M/jSd5fsyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tTrjlrmf;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB17606A325;
	Sat, 12 Dec 2026 01:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tTrjlrmf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797037416; x=1828573416;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TY0J+76tdM+UFxSTtGFnMEMcTnAPqrDeUpiHeNHgYBo=;
  b=tTrjlrmfkvNlcUTxxxEM7VBt/MOOrlttVNiXtDENTPbg/PnNliq+DQi4
   3olx5xlndcLt08kFP9xvVk/GCw9SmQ+o67gniqs8W2nKNX2+9xlnleTbZ
   MPooHvfJjWfoD+FLD2Y6mhdmb1VqpCJ+0Kj343rJBbsnp5T0FlIS1ifN8
   WoYTvQpzNAuEJWPWy55g+39kwwg26VOIqm6qBGYlUQ6VVUgIv+PHl9SNr
   77niAvmYWIPM9uhzj5BqA3hrz8DHc4a8e3WIyhzIABuSpMPU01+SnjXYk
   GTwklPXnH7rG9gHo1sejYy/A1RXL09YszesFhC8CakTCG2X114jnPHl3m
   w==;
X-CSE-ConnectionGUID: xxpHckq9Tp6XN3kJ4TThig==
X-CSE-MsgGUID: M//gPHkpTXGJRBRXTL5/5w==
X-IronPort-AV: E=Sophos;i="6.29,95,1794873600"; 
   d="scan'208";a="36712444"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 01:03:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:10522]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 97f0564d-aa5f-4342-91cf-3bad304bf57a; Sat, 12 Dec 2026 01:03:35 +0000 (UTC)
X-Farcaster-Flow-ID: 97f0564d-aa5f-4342-91cf-3bad304bf57a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:35 +0000
Received: from 6c7e67c92ceb.amazon.com (10.187.170.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 01:03:35 +0000
From: Nathan Gao <zcgao@amazon.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
CC: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge
 E . Hallyn" <serge@hallyn.com>, Shuah Khan <shuah@kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	Nathan Gao <zcgao@amazon.com>, <stable@vger.kernel.org>
Subject: [PATCH 1/2] landlock: Fix reparenting checks ignoring rules on the root directory
Date: Fri, 11 Dec 2026 17:02:37 -0800
Message-ID: <20261212010238.1210-2-zcgao@amazon.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261212010238.1210-1-zcgao@amazon.com>
References: <20261212010238.1210-1-zcgao@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When linking or renaming a file to another directory,
is_access_to_paths_allowed() walks up from the root of the common mount
point to the real root directory.  For each directory, it first checks
with no_more_access() whether the file would gain access rights from the
destination, and only then collects the rules tied to this directory.
The walk stops right after collecting the rules of the real root
directory, so these rules are never taken into account by
no_more_access().

On the root mount point, this is hidden because
collect_domain_accesses() already collects the rules of the mount
point's root, which is the real root directory.  On any other mount
point, a link or rename can be wrongly denied with -EXDEV.  For
instance, with /mnt being a mount point and this ruleset
(LANDLOCK_ACCESS_FS_ prefixes omitted):

  handled access rights: EXECUTE, READ_FILE, WRITE_FILE, REFER

  rule on    granted access rights
  /          READ_FILE
  /mnt/in    WRITE_FILE, REFER
  /mnt/out   READ_FILE, WRITE_FILE, REFER

renaming /mnt/in/f to /mnt/out/f returns -EXDEV, although the file has
the same access rights at both locations:

  file         granted by "/"   granted by the parent directory
  /mnt/in/f    READ_FILE        WRITE_FILE, REFER
  /mnt/out/f   READ_FILE        READ_FILE, WRITE_FILE, REFER

Because the rule on "/" is ignored, READ_FILE wrongly looks like a new
access right granted by /mnt/out.

EXECUTE is handled but granted nowhere on purpose: otherwise, the rule
on "/" would grant the last missing access right, and the walk would
allow the action without relying on no_more_access().

This bug only denies actions that should be allowed: the walked
directories are ancestors of both the source and the destination, so
taking their rules into account can only remove differences between
them, never add one.

Fix this by collecting the rules of the current directory before calling
no_more_access().

I found this issue with a CBMC model of the Landlock reparenting checks,
and confirmed it with a reproducer on a running kernel.  I used an AI
coding assistant (Kiro) to help analyze the issue and to write parts of
the tests and changelogs.  I reviewed and tested the code.

Fixes: b91c3e4ea756 ("landlock: Add support for file reparenting with LANDLOCK_ACCESS_FS_REFER")
Cc: stable@vger.kernel.org
Signed-off-by: Nathan Gao <zcgao@amazon.com>
---
 security/landlock/fs.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 2ab67bcad198..5791a4e5a692 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -899,6 +899,28 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 	 * restriction.
 	 */
 	while (true) {
+		/*
+		 * Collects the access rights granted by the current directory
+		 * before the no_more_access() check below, so that every
+		 * directory of the walk, including the last one (i.e. the real
+		 * root directory), is taken into account when comparing the
+		 * source and the destination hierarchies.
+		 */
+		if (get_inode_id(walker_path.dentry, &id)) {
+			allowed_parent1 =
+				allowed_parent1 ||
+				unmask_layers_fs(domain, id,
+						 access_masked_parent1,
+						 layer_masks_parent1,
+						 walker_path.dentry);
+			allowed_parent2 =
+				allowed_parent2 ||
+				unmask_layers_fs(domain, id,
+						 access_masked_parent2,
+						 layer_masks_parent2,
+						 walker_path.dentry);
+		}
+
 		/*
 		 * If at least all accesses allowed on the destination are
 		 * already allowed on the source, respectively if there is at
@@ -939,21 +961,6 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 				break;
 		}
 
-		if (get_inode_id(walker_path.dentry, &id)) {
-			allowed_parent1 =
-				allowed_parent1 ||
-				unmask_layers_fs(domain, id,
-						 access_masked_parent1,
-						 layer_masks_parent1,
-						 walker_path.dentry);
-			allowed_parent2 =
-				allowed_parent2 ||
-				unmask_layers_fs(domain, id,
-						 access_masked_parent2,
-						 layer_masks_parent2,
-						 walker_path.dentry);
-		}
-
 		/* Stops when a rule from each layer grants access. */
 		if (allowed_parent1 && allowed_parent2)
 			break;
-- 
2.55.0

