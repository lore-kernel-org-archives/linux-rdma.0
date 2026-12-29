Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548774;
	b=1HXVKASCwJfoNlGP0y/p7XRO833MnHyI69HSF+Ef3VSLafOpgSRza2k11DbqFlLbzhBf
	 5A0oMxQ+i+bKsgKKzmNWaNnH7fbLRCaxKh3P0dY3YtaQZZuQ6cbPrFAE6u6tPoci8LjTI
	 x59LMP5b5+UyRgV2no/AYB5mmnBhNYLTvAd+sqK7xGz/KC/yC+l84uhPvwH4/XDDdhBHE
	 uWx0OrMsnTV4KnaKmQ5zuVo4zdm7z4nzxG9XlReRx8rp1Es47pVA+DBx+MkYKBDvBznTK
	 ocdqln4GBtfxyZudFW7G5wuI/JHqBTaLwexZao/kXukTN2XbxDgmtfCMPS6BekrwSpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JFUt9ugEmgtBxdj7EHiXeGhgkhMzny6UtmciacBWpbs=;
	b=N1r2EcQ71GEPTrFpemkJn/UJCdm98jsfroJbqmiqutCpROSdyTm6qhyQRtAVcLwCWOy4
	 5uKVDFmCwRi/UTFd+YpVbzIV9bW3vApJFS12duWQBt/JQC4j9sD9xXOXG6f2TvaZItxuj
	 dtP+429p38jiIBC71ehZ/3tK38gmRjTetB+OXAck5YkVOYkXySBRQ2wYlCnaVSOYef9Pk
	 lhosa/LltbzyeHTqV4kHmjcSFARREWlsRuc9xmlP1k4EgqdDkxpKaobOJ4auTp7YNJeCL
	 SqrYEPzePUbwHfxWD4Ty44Qm3GxH+EByQi1CX6s9+QpW/qjLO0/bUT4mQgkU3HLvEJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIvZC1Cc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29709606A68A;
	Tue, 29 Dec 2026 12:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIvZC1Cc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548774;
	b=2Dy2Ursq5nPAlWaT5rsFS0EEG6zQQgnGA8PUv6VUui6WA2o8cCXzxbZthIWe5/ZpFh+j
	 d/KaUQvRSVSV+5LbQvsLUUQ1V3/ha3STa8A+bQMgHuJMTzoAu0b+wFA3abvqUWMUwv/+z
	 7jxDjT3mcwO3pv2tEwRJRxYvtGlXNyDVtgWQW8sI4ZzmhJCYTF3gHj0DjGPPbf/+PUZe2
	 cK3ZT/K5ztaCnhy0kV7Ie1/tjLQIm0QhY14oySceES5Gtjgz/XsAgjxlL7pO67SeHiK3H
	 b5feDRTjxn7aT4dlDQp33t1DZGygZ6JBa9k1Ut3mXgwb6/bqCp4kAyycH2j3hlu2SOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JFUt9ugEmgtBxdj7EHiXeGhgkhMzny6UtmciacBWpbs=;
	b=RNCk4XOntpy+SuBBzwZj123BX1/X3TEouZRR2XNRIHHSrHAmZZNKG2ZCP1W9J3R1YB98
	 yrk3X9IlHfenXBoIkE1+NCMO0f4JVUylRLeerWy7EHSaWMBuXsxUUJZuD0R3fN6ZoO2Fm
	 /DFQeC9M1fzvwNAuFfLPpmfY7WzPz0HKosMfh5uudDs1ysYtFJuT4KVXuXj0QGjDBd4Qp
	 U3KoOcH1fJBLHwRio+7lZNNWXe4F+XHoe2TWHavxH+MvFnZuXJ5fjb0ChbWWGSzEl52OR
	 845N3bDFlrpoac99E2r+dnH+x4QLdMPd+yITAdiUqJjE3AplzeNR50yzBPsSv6GqPbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75F2A1F000DE;
	Tue, 29 Dec 2026 12:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548774;
	bh=JFUt9ugEmgtBxdj7EHiXeGhgkhMzny6UtmciacBWpbs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RIvZC1Ccup2KbWklrW0n1CRkt/qXKvl4xQg/CQ+uaUtR+M8PwYYCXqhF4FRJ1zobv
	 3yvfgSYfoRpnUHsyKWBZvINY76rl+S8UHgbURm0Zz4pz7fA5y7u0ITg8CHh6iBl6e3
	 KuY9edeZUSPDzjeg1L09AKwFDhpJIalOVveXTuwXIHoY45ozOxoNjR6gyngM+fxdbj
	 tIOPRLhsI2qI0pU6y5KnlFlxIWJY4aB57MKGhsox5Jofd1dMWtKielQJbwA60qDjl/
	 R1VkbeLWvstz/vIEnbYVm7v5SviHL2NadebF4KQQUwLCZe7/gg6mX011+KlV1iguHF
	 ZcUV6EsoF4Udg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05F3558663;
	Tue, 29 Dec 2026 12:52:53 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:52:53 +0200
Subject: [PATCH rdma-next] RDMA/rxe: do not bind a type 2 MW to a QP that
 is being destroyed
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
Message-Id: <20261229-p-03-v1-1-836f5e84cfce@akamai.com>
X-B4-Tracking: v=1; b=H4sIACStM2sC/yWMwQqDMBAFf0XeuQu6Smz7K8VDjGvdQlNJbAmI/
 260x2GGWRElqETcixVBfhr14zNUlwJusv4ppENmcMmmYr7STGVNpq/d6AzfWtsgp3OQUdO5eSA
 Mb0te0oLur+K3f4lbjg22bQdMas15cwAAAA==
X-Change-ID: 20261228-p-03-6b3cfc6297a4
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Youngsung Ahn <ays511.kr@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548772; l=4440;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=dAYihlfzuZi9Y3fdasaq1r2cnXE0HAfedJxRqSNkbZg=;
 b=uORqCSPIWODvs9C7iPhyfVou15StQj/jOLwfCEWHKJV0p+DrLHl2UY+Oea+Bwhj8vCn/D3tzI
 VznlWf0geJOBuX3GRojAq7EMh9BwjWLw/ggcrOADPX+oibHysqjhdpW
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

Commit 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs
still bound") made rxe_destroy_qp() fail with -EBUSY while
qp->mw_bind_num is not zero, because each bound type 2 MW holds a
reference on the QP and points to it.

The bind itself runs later in the send task, which destroy does not
stop. A type 2 bind that was posted before the destroy can therefore
run after rxe_qp_chk_destroy() has seen a zero count. It takes a new
QP reference, __rxe_cleanup() times out waiting for it and the QP is
freed anyway, with mw->qp still pointing to it. Invalidating or
deallocating the MW later uses the freed QP.

Make the check and the bind exclusive: rxe_qp_chk_destroy() sets
mw_bind_num from 0 to -1 with atomic_cmpxchg(), and rxe_bind_mw() only
binds a type 2 MW if atomic_inc_unless_negative() succeeds, otherwise
the bind fails like any other invalid bind. A failed destroy does not
change the count, so the QP stays usable.

Stopping the send task in destroy was not used instead: response
packets queued for the QP hold a QP reference and are only consumed by
that task, so destroy could then wait for its own timeout.

Found with an AI-assisted code review (Claude Code).

Tested on a KASAN kernel in QEMU with a reproducer that queues many
binds ending with a type 2 bind, rings the doorbell and destroys the
QP at once: before this patch the destroy hit the 50 s timeout WARN in
__rxe_cleanup() and deallocating the MW then caused a KASAN
slab-use-after-free in rxe_mw_cleanup(); with it the destroy returned
within seconds, without the WARN, and there was no KASAN report in 4
runs (127 rounds); destroying a QP with a bound type 2 MW still fails
with -EBUSY and the QP stays usable: it binds another type 2 MW,
invalidating or deallocating the MWs works, and then the destroy
succeeds.

Fixes: 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs still bound")
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
---
 drivers/infiniband/sw/rxe/rxe_mw.c | 12 +++++++++++-
 drivers/infiniband/sw/rxe/rxe_qp.c |  5 ++++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mw.c b/drivers/infiniband/sw/rxe/rxe_mw.c
index 82a20a96a351..151cd44a251f 100644
--- a/drivers/infiniband/sw/rxe/rxe_mw.c
+++ b/drivers/infiniband/sw/rxe/rxe_mw.c
@@ -160,8 +160,8 @@ static void rxe_do_bind_mw(struct rxe_qp *qp, struct rxe_send_wqe *wqe,
 	}
 
 	if (mw->ibmw.type == IB_MW_TYPE_2) {
+		/* qp->mw_bind_num was raised by rxe_bind_mw() */
 		rxe_get(qp);
-		atomic_inc(&qp->mw_bind_num);
 		mw->qp = qp;
 	}
 }
@@ -214,6 +214,16 @@ int rxe_bind_mw(struct rxe_qp *qp, struct rxe_send_wqe *wqe)
 	if (ret)
 		goto err_unlock;
 
+	/* A negative count means that the QP is being destroyed, see
+	 * rxe_qp_chk_destroy(). Do not bind a type 2 MW to it then.
+	 */
+	if (mw->ibmw.type == IB_MW_TYPE_2 &&
+	    unlikely(!atomic_inc_unless_negative(&qp->mw_bind_num))) {
+		rxe_dbg_mw(mw, "attempt to bind a type 2 MW to a QP being destroyed\n");
+		ret = -EINVAL;
+		goto err_unlock;
+	}
+
 	rxe_do_bind_mw(qp, wqe, mw, mr, access);
 err_unlock:
 	spin_unlock_bh(&mw->lock);
diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
index 7c095fe3b73c..256549fde06e 100644
--- a/drivers/infiniband/sw/rxe/rxe_qp.c
+++ b/drivers/infiniband/sw/rxe/rxe_qp.c
@@ -865,8 +865,11 @@ int rxe_qp_chk_destroy(struct rxe_qp *qp)
 	 * bound type 2 memory windows will fail immediately.  Otherwise the
 	 * QP is freed with those references outstanding and the windows are
 	 * left pointing at freed memory (use-after-free).
+	 *
+	 * The send task can still bind a type 2 MW after this check, so
+	 * make the count negative to make rxe_bind_mw() refuse that.
 	 */
-	if (atomic_read(&qp->mw_bind_num)) {
+	if (atomic_cmpxchg(&qp->mw_bind_num, 0, -1)) {
 		rxe_dbg_qp(qp, "Attempt to destroy while type 2 MWs are bound\n");
 		return -EBUSY;
 	}

---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261228-p-03-6b3cfc6297a4

Best regards,
--  
Shahak Morag <smorag@akamai.com>


