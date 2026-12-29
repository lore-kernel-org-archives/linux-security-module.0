Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561996;
	b=YyF2uY/lZnteScqh2UVRTJ6IQLgW2zzmZ9cIrmskHxVPQ2q0OBOHHoiXyVs/axm8oEms
	 I8SyDrF+8Cd8H39F6YqaELo0mEtvjrcvzBX7OzIJSCc2C/Ya8JXmt32gQg00OxUOkYVFF
	 +l+hk9EiG9r3sl5Cnb1etNzN/3GLzBNkX3UykAp1rIl94PZEVB+F49wzsrn616OZUmjPI
	 kCZ4mfXrZtodaVEh6fF+CwGctaU40TKkaabmd0x9Ec8uiFcw2HaNiGwwDVoViSAWJkwei
	 GbOEvkp/WTV8kO7UuU5XFDz3b1vAmCqGzW5N9bDijXMFx1DTk/s4Z7kr4Re5y/diV8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
	b=cHcq1/u1M0rJY/RHPGIszBfVybdboCGbFBVk52+5Sxl25hfYPUjMrioONi0b8G9rvUgH
	 0jHvb32tOnHYZnY4+Ff06Uyhi/ZQDgzFaqrJPeMnyq0/JVsUXDuJiRRfWsBu/rPMGZOTL
	 KKSPKz98JhbTpiV04/dniJcP+ghT2GfFWPsVNWE5RLHmunI3h/99GtcKKlWrHSKEInbHr
	 oQgATD3K54KMT6StuxJvhjWobgkWXhwBKsokxG9QhdCEksFc7+316LvD0MRqsmTLBdFbc
	 /xLjMNgaNa245YW7yoSxc/C8nr4iMsV5XTb5TRWxi0kfKrfmL6kpftrGho8J0WQJS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F387606A683
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F387606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso2248101a91.3
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561995; x=1799166795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=ocPci0jnCKO46EixWYN3T4C3NV3OmFRr/kcV3y79oSOkwPyKS3RlprqoVWmLj6e5/k
         WlpFi5H8nMWFOfJqjgy6jJ5+PqzPjuVbHWL5zqv1ZLZbbMvy1WWfXyNqGdlE1IBX9VPd
         GcDoMDrx40AF4MmPmz/Ls7BqEkyxXN+UjJNrhz/8zJt39tkFAVZYiK36Ijmq1I5m37D3
         BhOScrOD52JEe6YM5b+lE58vd2t3tsjZv288rUUO1DhPD43i9oZhSdJl5+qW1TmxK10P
         P2PlglLgMZGbZbPDmxlQHCHvVPSOGIDpiJ22gWK+GDxZcT69nAOWpfBeOwDLD9piD8LF
         0mew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561995; x=1799166795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=r/ZpR5Wi9Kv3fREC2xKdP8Pla4vtWVNSwAydib4wBWgNrqFDov/8yHKcdlmOHYsTRv
         yUOhrh5czY612B1qmEqhh+5WXZ+zRGQNOOBYP5Ny2Q3OEOCY3+1gK2N7wEKMj4CTxgDZ
         e7PcIvzCpHdY8InEZ3dtoC8wvlAflGl8Oq4o5Gn8Lc8ZEoNw4U7IZ76RqhfOAlw2dPut
         4wf8Z8rzxOe1ShmgFSM9IWss3zw/0OZrCba1nl7gq7zxheyV1TdJNCFcBo1No7m7Jy7G
         D/gTwepFg902Medm2tW3LaPK3SmCLLDStUHwgY1TrO411OhmnLeI+Yte9JVaNmc+f3bp
         B52A==
X-Forwarded-Encrypted: i=1; AL+hErE+nRhhuW9cz3/vt1El6VCxsH8olDT6bhm/ygTnpTXVafW7Z6VR8Fdfg+ehZKx/n2cgo3jjnp44qMN6MTx4Tkn2mHevZH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfct49e39X47dnCCveGuZD9igVBhQJ8IU3csv1iWZTYvh/cMQP
	OdO4RflUTBUqhbIMjs7jPRjbNrObq96TqYSFnU6lzQncImspCpbWUFOL
X-Gm-Gg: AZFdTZfGfZVYPGyKstYaEGmsBgTIqhcBu7Bv7xT4LWvrprz+VRFbd8xwSayBvYOWkzS
	4hfJ/ikvYhKH3PUqYCjnzes59gjJLSwrPtpflDghbhv+7vdA/5DJe4tbpczzd54nNMF2dAsVxzP
	AVnRtfoZTq++0gI8f4yr2jUdHDfey7c9HFoA6lhSr8nREkNUo183y0nHQ8+RRFUmy39CDrnvqAa
	Vjieu9rm7a6eOXA8JgcMkMWczvPwQI9uIQzmgveAX8xXNULpss4yEH8mXc8XvlbTFwiF6E1gSX/
	p3LyhqQEqxMYTDyCZiaCVe7hXBi0lDuzCl0sayCZ/VAQNsFMwN9iONxRiDP2bt3lH1etRKVZN05
	i3byB9yco3kUlatWRhiCYP9VbK4HxXZ1DzfjyvEO0/NMD2Xa8N6HQ2OOFDLh0CUYY7FzttjCGET
	w30izxj3kCEBLD0/C6NOtTL8L1tMyeic4FaEoIN5TkPouImNXzZMdKrwFtNFCQR4KuIjai1MbEm
	r1cewds7kbWloEIIPJNsCqawNWlraC/YrNPgO0bCRMM1S1CkWsSkcGr+Lila2n64qP6ZaRzjxVp
	gZoiI92+pCtyVyh0CsiP9a0bpvDBh7lIwG7Lc4icdvDcdbrrZUiOGiwc9QptO0+MviDpCbmi8wa
	2TcWT1NmKfl/ne65XbZOsUjs6OA4HAE9SSz2+M3VQvITUfyA7OLYdCmHt9Y3IHf1qQdLtZbDYCH
	Q=
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19249420a91.43.1798561994878;
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat values in replies
Date: Wed, 30 Dec 2026 02:32:17 +1000
Message-ID: <20261229163222.2650404-10-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

RFC 7861 adds four auth_stat values with which a server refuses an
RPCSEC_GSS_CREATE. rpc_decode_header() takes them for an unparsable reply
and fails the call with -EIO. Fail it with -EACCES instead, and add a
tracepoint that shows which one the server sent.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 include/trace/events/sunrpc.h | 40 +++++++++++++++++++++++++++++++++++
 net/sunrpc/clnt.c             |  7 ++++++
 2 files changed, 47 insertions(+)

diff --git a/include/trace/events/sunrpc.h b/include/trace/events/sunrpc.h
index 5b5ad7778ca4..942acbeb8e4c 100644
--- a/include/trace/events/sunrpc.h
+++ b/include/trace/events/sunrpc.h
@@ -543,6 +543,46 @@ DEFINE_RPC_REPLY_EVENT(stale_creds);
 DEFINE_RPC_REPLY_EVENT(bad_creds);
 DEFINE_RPC_REPLY_EVENT(auth_tooweak);
 
+TRACE_DEFINE_ENUM(RPCSEC_GSS_INNER_CREDPROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_LABEL_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_PRIVILEGE_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_UNKNOWN_MESSAGE);
+
+TRACE_EVENT(rpc__gss3_refused,
+	TP_PROTO(
+		const struct rpc_task *task,
+		u32 auth_stat
+	),
+
+	TP_ARGS(task, auth_stat),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, task_id)
+		__field(unsigned int, client_id)
+		__field(u32, xid)
+		__field(u32, auth_stat)
+		__string(servername, task->tk_xprt->servername)
+	),
+
+	TP_fast_assign(
+		__entry->task_id = task->tk_pid;
+		__entry->client_id = task->tk_client->cl_clid;
+		__entry->xid = be32_to_cpu(task->tk_rqstp->rq_xid);
+		__entry->auth_stat = auth_stat;
+		__assign_str(servername);
+	),
+
+	TP_printk(SUNRPC_TRACE_TASK_SPECIFIER
+		  " server=%s xid=0x%08x auth_stat=%s",
+		__entry->task_id, __entry->client_id, __get_str(servername),
+		__entry->xid,
+		__print_symbolic(__entry->auth_stat,
+			{ RPCSEC_GSS_INNER_CREDPROBLEM,	"INNER_CREDPROBLEM" },
+			{ RPCSEC_GSS_LABEL_PROBLEM,	"LABEL_PROBLEM" },
+			{ RPCSEC_GSS_PRIVILEGE_PROBLEM,	"PRIVILEGE_PROBLEM" },
+			{ RPCSEC_GSS_UNKNOWN_MESSAGE,	"UNKNOWN_MESSAGE" }))
+);
+
 #define DEFINE_RPCB_ERROR_EVENT(name)					\
 	DEFINE_EVENT(rpc_reply_event, rpcb_##name##_err,		\
 			TP_PROTO(					\
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bfd54..ad0a0d03ca76 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2911,6 +2911,13 @@ rpc_decode_header(struct rpc_task *task, struct xdr_stream *xdr)
 		pr_warn("RPC: server %s requires stronger authentication.\n",
 			task->tk_xprt->servername);
 		break;
+	case rpcsec_gsserr_inner_credproblem:
+	case rpcsec_gsserr_label_problem:
+	case rpcsec_gsserr_privilege_problem:
+	case rpcsec_gsserr_unknown_message:
+		/* RPCSEC_GSSv3 refused an RPCSEC_GSS_CREATE (RFC 7861) */
+		trace_rpc__gss3_refused(task, be32_to_cpup(p - 1));
+		break;
 	default:
 		goto out_unparsable;
 	}
-- 
2.56.0

