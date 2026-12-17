Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533362;
	b=s6yF/M7PRyNyQqJQSCIyQ1Cc/KWAC4CUwhU7dso+UX0NnKrkJ2sgPrB0XELDmeiUcO5F
	 OIOMHKhQOt6ICSlpwaSjPA0iSAv7oWDP+a5T6qtsXcS4yQwFyTPB1o8ytKQWtJdIpxPd1
	 5oOBZ8aWyt8xf8WSP2X/ITg77r3srqW+a4D85FzCuP0MTAUev87OKxqnHTq4ot2zEjStw
	 Flmcfers8OYf+nZgoVMevBb9S15vwUK7sQL8I63/gURfHpq3FbF/ThMncpaDdc/82Xo5q
	 63dJqhmd3+J2AcxXzyESCE+k7OefQOb+laBbjutccg7ILz2j3zddzdPd/iW0X+8BR2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=75jXKT7sSsfUi3zCJLJkE1kwG550ZED2n3td0QebhEY=;
	b=dxLcX+xEctjH1CP4gZqfnaRqstc7zlqtxHHEKllQWVbLb45ov13EQEuihhchM1X+3yk/
	 0swwiWn3vu4hSkAkSiLGvLwFU4M068Od2167PewE1YYLFVCZ5aQ7UMu8w+bIDzTsngzBv
	 Cx5DzgnpHy6PLr2sBYxkL1KRdUFbA2Ky1nj0YvYeox426Pnu6ED+7M2XScf4mdf/1ikWo
	 YN7fEeYnQO/R+vwEVM+4cEN0EGbW+fqzOeoSbnkImJtKJNeOtq+LQ/yxCva44fFuNacR6
	 vHdUo8mUxl4N7raFbU5X8RctLWXZRV/0BP1w63iIpe8Zaml6VybhpmukvVL2aZ8SblQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7HAp3a1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB4C606B79B;
	Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7HAp3a1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533362;
	b=nGsMTkMNJXWY2/l8q1H4TDuT/AixbyEcH0T/n7DiLMRNLGQtPPV/c/r8PnmcGU1X3854
	 BjPG/K0vtyHN2Befyea1fAlWhouajLTbdYQVYcTmdrDtU+ncATQ8GhDHsw6zvyO6GhF31
	 telCSqmCVNSq4kPsfTGj28Ly2czMGc/B+Xvy8uoLkmocW4uvePwWKeVd66+PE2BMmtw0a
	 LI3FPez0EWzE9YZ8HVKWhKSUf/IIkCHvO4jSfbiEWqKNNbfsw4kFj9Pjfw1tvvjCwAZFR
	 rnCk4t9fTzx3z0u2w7VYt80XVHhe/kSlH1RPyaAOMkqVFw08eU2d4fRZvqYLMaOE6KQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=75jXKT7sSsfUi3zCJLJkE1kwG550ZED2n3td0QebhEY=;
	b=iFQnggiz7wWiaXy1GjG7Nd4+AjHZ7lLQWXDvJrszaKXAyEWtXTWqCtD5I9H2nxnrxlOt
	 vyZNZvsj0DHNL9HG9IHAAaoLJbdmaHuV6ZLy49Ss42Fx7sou0ekQnvfLfUNkj89JEfOp8
	 JoL8gQQJV/mmL5g8TphYcwuQWMBKsBTVPHD3OoDVsXoQTz3uU9BhUoA3ndEMEt/3c4bak
	 Y+K9GpVI7R8zCflQfeBKHkZMJsjMVADnuXnYNHbFdsXQ8Vctryn1BPWDDBh9yVbeHpk1W
	 rqzh5XdgiIZVGnOQ7fDTeKYkFSRy53wpCRQCfpfu946SnX9cj4VIA7Hl9Rx019L8Dtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE0C11F000DE;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533362;
	bh=75jXKT7sSsfUi3zCJLJkE1kwG550ZED2n3td0QebhEY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k7HAp3a1nYcIY8fXLDXCHGlr+NbJTMBpb1q1zs04xmsBXCpLP1lWFvgGJ0j3x8hbF
	 3yISm2XOrgD+K861tL+D8kQh6RxyFJ0u3ZWVxfzSnk7iixbFFbHLV00Vby93GNskez
	 DbT2vnGNLWRlnCzQ/GGd0zX16KKT9D7K3Doxh3DK5msVF9nEtTVnJn6g8S6055OMP6
	 eRFNIacN1kpUlATQSZMjx3PSEfqt6oBFfWW5YJBXW/eVJ44DtcRBfBd0VJ7G12pcSK
	 XrE4mNM5BkPomh3NKsa3JLNMWCjBLlxpBzPsVhpClo9NEslAPyI/MpaDCgekVryKVg
	 0i68TmG0olG1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D7EA41218;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:49:02 -0800
Subject: [PATCH rdma-next v4 04/14] RDMA/core: report the reliable
 unconnected device capabilities
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-uet-ib-core-v4-4-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=4825;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=eh4MqGNY+0Uz+NarvbfCv6vnINYp6NsZBNqS7R4D90M=;
 b=pdMeYlMeRMML/sNvEIKbbAqHyLbwWkS9fnpjZrRI739MPX0EOQHXoIUS7fDPthPFN/MmCnE7O
 pbqnQolJf2oDUg5rRl9gT19aMl0cJDOGS+41BYIPvXoh/jkayybCuCB
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

Add the capability bits a device uses to advertise reliable unconnected
support alongside additional features: the transport itself, 64-bit
immediate data, 64-bit memory keys, caller-chosen keys, and the four
memory region access restrictions.

Report the job, job key, and address table limits through the extended
query_device response so userspace can size against them.

Jobs are optional on top of the transport. A device without them reports
max_job_ids as 0, so they need no capability bit of their own.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 drivers/infiniband/core/uverbs_cmd.c |  3 +++
 include/rdma/ib_verbs.h              | 14 ++++++++++++++
 include/uapi/rdma/ib_user_verbs.h    | 27 +++++++++++++++++++++++++++
 3 files changed, 44 insertions(+)

diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index 3e65dafbc89f..95f8c2ff53ab 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -3601,6 +3601,9 @@ static int ib_uverbs_ex_query_device(struct uverbs_attr_bundle *attrs)
 	resp.cq_moderation_caps.max_cq_moderation_period =
 		attr.cq_caps.max_cq_moderation_period;
 	resp.max_dm_size = attr.max_dm_size;
+	resp.max_job_ids = attr.max_job_ids;
+	resp.max_job_keys = attr.max_job_keys;
+	resp.max_addr_entries = attr.max_addr_entries;
 	resp.response_length = uverbs_response_length(attrs, sizeof(resp));
 
 	return uverbs_response(attrs, &resp, sizeof(resp));
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index d6864669e6b1..18b4fd22c790 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -278,6 +278,14 @@ enum ib_device_cap_flags {
 	IB_DEVICE_FLUSH_PERSISTENT = IB_UVERBS_DEVICE_FLUSH_PERSISTENT,
 	IB_DEVICE_ATOMIC_WRITE = IB_UVERBS_DEVICE_ATOMIC_WRITE,
 	IB_DEVICE_CC_DMA_BOUNCE = IB_UVERBS_DEVICE_CC_DMA_BOUNCE,
+	IB_DEVICE_RU = IB_UVERBS_DEVICE_RU,
+	IB_DEVICE_IMM64 = IB_UVERBS_DEVICE_IMM64,
+	IB_DEVICE_KEY64 = IB_UVERBS_DEVICE_KEY64,
+	IB_DEVICE_USER_RKEY = IB_UVERBS_DEVICE_USER_RKEY,
+	IB_DEVICE_MR_UNRESTRICTED = IB_UVERBS_DEVICE_MR_UNRESTRICTED,
+	IB_DEVICE_MR_JOB_RESTRICTED = IB_UVERBS_DEVICE_MR_JOB_RESTRICTED,
+	IB_DEVICE_MR_QP_RESTRICTED = IB_UVERBS_DEVICE_MR_QP_RESTRICTED,
+	IB_DEVICE_MR_QP_JOB_RESTRICTED = IB_UVERBS_DEVICE_MR_QP_JOB_RESTRICTED,
 };
 
 enum ib_kernel_cap_flags {
@@ -456,6 +464,12 @@ struct ib_device_attr {
 	u64			max_dm_size;
 	/* Max entries for sgl for optimized performance per READ */
 	u32			max_sgl_rd;
+	/* Jobs allocated at once, not the largest JobID; 0 without jobs */
+	u32			max_job_ids;
+	/* Job keys allocated at once */
+	u32			max_job_keys;
+	/* Largest address table a single job may have */
+	u32			max_addr_entries;
 };
 
 enum ib_mtu {
diff --git a/include/uapi/rdma/ib_user_verbs.h b/include/uapi/rdma/ib_user_verbs.h
index 565301594634..46da6d685080 100644
--- a/include/uapi/rdma/ib_user_verbs.h
+++ b/include/uapi/rdma/ib_user_verbs.h
@@ -300,6 +300,10 @@ struct ib_uverbs_ex_query_device_resp {
 	__aligned_u64 max_dm_size;
 	__u32 xrc_odp_caps;
 	__u32 reserved;
+	__u32 max_job_ids; /* jobs allocated at once, not a JobID */
+	__u32 max_job_keys; /* job keys allocated at once */
+	__u32 max_addr_entries; /* largest address table of one job */
+	__u32 reserved2;
 };
 
 struct ib_uverbs_query_port {
@@ -1370,6 +1374,29 @@ enum ib_uverbs_device_cap_flags {
 	IB_UVERBS_DEVICE_ATOMIC_WRITE = 1ULL << 40,
 	/* CoCo guest with DMA bounce buffering required */
 	IB_UVERBS_DEVICE_CC_DMA_BOUNCE = 1ULL << 41,
+	/* Reliable unconnected QPs. Jobs are optional, see max_job_ids */
+	IB_UVERBS_DEVICE_RU = 1ULL << 42,
+	/* 64-bit immediate data on at least one QP type */
+	IB_UVERBS_DEVICE_IMM64 = 1ULL << 43,
+	/* An MR may carry 64-bit keys as a second name beside its 32-bit ones */
+	IB_UVERBS_DEVICE_KEY64 = 1ULL << 44,
+	/* MR registration with a caller-chosen rkey */
+	IB_UVERBS_DEVICE_USER_RKEY = 1ULL << 45,
+	/*
+	 * MR access restrictions, meaningful only with IB_UVERBS_DEVICE_RU.
+	 * Each names what an incoming request must match, and each is its own
+	 * match: supporting two does not imply their combination. A region in
+	 * a class the device does not advertise, such as one waiting to be
+	 * attached to a QP or detached from one, is reachable by no peer.
+	 */
+	/* PD: any QP */
+	IB_UVERBS_DEVICE_MR_UNRESTRICTED = 1ULL << 46,
+	/* PD and JobID: any QP, one job */
+	IB_UVERBS_DEVICE_MR_JOB_RESTRICTED = 1ULL << 47,
+	/* PD and QP: the QP the MR is attached to */
+	IB_UVERBS_DEVICE_MR_QP_RESTRICTED = 1ULL << 48,
+	/* PD, QP and JobID: the attached QP, one job */
+	IB_UVERBS_DEVICE_MR_QP_JOB_RESTRICTED = 1ULL << 49,
 };
 
 enum ib_uverbs_raw_packet_caps {

-- 
2.56.1


