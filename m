Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380060;
	b=0XL1CSr9LjO691c1e6iIXuPXyAyEFktrusKbD8k/HDI7NahWnfjpFzjqH3q+q6508a/V
	 L++4VmiaewFGnYFAieQa/blqjdfSWEWzK+f7qvD4h9eMBQcTY5oDBhus+HFvh1wUO/9xZ
	 kbeZfcIl4ayAPCK9yxR6LWH0zuSkAJl+2sNLmHSNYeA39iu6xirERyjPcPqf5ksaRc7rS
	 oLmTzuq5j6TwOC6tTz3QXvROIxP2E9ZpvgJuxjoHXIlnJ3qSeKWjeeiKM4N45ybiXf9FE
	 lde3lpAzDT47G8E33ERE0+K1VhY8INVTjIOUgJKkgc64RsCH10WGUfDJEpKEjIic+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ay7MZkoIhxfhd/R95SlxN0xCbZMyj/PJydEhWpf+j+0=;
	b=0cGGo8/bDdCHAchdf3O+2cYMc6R9mdKa9MgKqtiUC9DM7yu5ZwfSk6HEFLUuXm3eRhGQ
	 i6qHFXVc8oXZ8XJHXmn0ROT1T6Nhd4My9Z43YD1VwBDNuWP34PHt15jwQfmYH0cX6k8+7
	 PiwYCryvdvj4GZ36JtzqroCf7lMzA/gId3hHS5BYesdFNlw2EfQCjdxrMygX8zqGXmzM5
	 s4fuHZEnHT1LwRf61lvph2xjdWF15CwJldE7py0qeZNWyb9AlCYnplRBJKMNXX6W4VQNL
	 pcH2Y8rHAuGOmlWC3RXPetC0xTaBXp8gEGcgbVF2wDeILWhWeQiGVs2DV56n8GFsO4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS+t5sy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5796F606A31A;
	Sun, 27 Dec 2026 14:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS+t5sy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D34F1F00936;
	Sun, 27 Dec 2026 14:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380060;
	bh=Ay7MZkoIhxfhd/R95SlxN0xCbZMyj/PJydEhWpf+j+0=;
	h=From:To:Cc:Subject:Date;
	b=aS+t5sy9TcKcRiSNnGSqSZriarbnO6JagAf5TqfR99ZVBO1jG4z1BUkwpbw2+lyEd
	 WfCSApmFCravlS2Sw9EQ7CjymX28M3tLrJ+HjcaE3GQD/m8mCgJtGn7kBD/7xyci9r
	 +iGeK1eVP2WHSXqNFD/r8jtpklOsNCQApgOBI2NWCyPilPmJDs7KB3Lc41dqK6a05L
	 5omQ/UBv8T/CX4EYmLPBDJ0phLCIM+4fbdDKyLl/bqVYy9Nsek68b9UMEsjCQxed44
	 BSRK/CoJsxoFHA9aUUQKq1g95JSUtIDWwx9lf1I1YmUlZ3PCd0LxB+tcphqnEZAJLH
	 jnLfAiuDLrCAA==
From: Sasha Levin <sashal@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daniel Jurgens <danielj@nvidia.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH rdma-rc] RDMA/core: Fix use after free in the PKey security recheck
Date: Sun, 27 Dec 2026 09:00:58 -0500
Message-ID: <20261227140058.3384878-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Changing the port or PKey settings of a QP while its PKey permissions
are rechecked can make the recheck read and write freed memory. The
recheck runs when a PKey table, a subnet prefix or the LSM policy
changes. The bug needs an LSM that denies one of the PKeys:

  BUG: KASAN: slab-use-after-free in ib_security_cache_change+0x4d7/0x950 [ib_core]
  Read of size 8 at addr ff110001119a2030 by task kworker/6:0/52
  Workqueue: infiniband ib_cache_event_task [ib_core]
  Call Trace:
   ib_security_cache_change+0x4d7/0x950 [ib_core]
   ib_cache_update+0x76a/0xb00 [ib_core]
   ib_cache_event_task+0xac/0x190 [ib_core]
  Allocated by task 423:
   ib_security_modify_qp+0x1e5/0xaa0 [ib_core]
  Freed by task 423:
   kfree+0x195/0x500
   ib_security_modify_qp+0x629/0xaa0 [ib_core]

check_pkey_qps() puts the denied QPs on a list, drops qp_list_lock and
takes the security mutex of each QP to move it to the error state. The
list entry is in struct ib_ports_pkeys, the settings of the QP.
ib_security_modify_qp() holds that mutex when it frees the settings it
has replaced, or the new ones if the modify fails, and does not check
whether they are on the list. The recheck then gets the mutex, reads
pp->sec from freed memory and calls list_del() on it.

Queue struct ib_qp_security instead, which is not freed before
ib_destroy_qp_security_end() has waited for the recheck. This leaves one
list entry per QP, and rechecks of different PKey lists can find the
same QP at once, so claim it with a cmpxchg on error_list_count. A
recheck that loses skips the QP, the winner takes care of it.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: d291f1a65232 ("IB/core: Enforce PKey security on QPs")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 drivers/infiniband/core/security.c | 38 ++++++++++++++++++------------
 include/rdma/ib_verbs.h            |  3 ++-
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/infiniband/core/security.c b/drivers/infiniband/core/security.c
index a82c46965416a..6fd21fb3523eb 100644
--- a/drivers/infiniband/core/security.c
+++ b/drivers/infiniband/core/security.c
@@ -196,7 +196,8 @@ static inline void check_pkey_qps(struct pkey_index_qp_list *pkey,
 				  u32 port_num,
 				  u64 subnet_prefix)
 {
-	struct ib_port_pkey *pp, *tmp_pp;
+	struct ib_qp_security *sec, *tmp_sec;
+	struct ib_port_pkey *pp;
 	bool comp;
 	LIST_HEAD(to_error_list);
 	u16 pkey_val;
@@ -207,33 +208,40 @@ static inline void check_pkey_qps(struct pkey_index_qp_list *pkey,
 				&pkey_val)) {
 		spin_lock(&pkey->qp_list_lock);
 		list_for_each_entry(pp, &pkey->qp_list, qp_list) {
-			if (atomic_read(&pp->sec->error_list_count))
+			sec = pp->sec;
+			if (atomic_read(&sec->error_list_count))
 				continue;
 
+			/*
+			 * Queue the security structure and not *pp, which a
+			 * modify can free at any time. A QP is on several
+			 * PKey lists, so a recheck of another list can find it
+			 * at the same time: only one of them gets the entry.
+			 */
 			if (enforce_qp_pkey_security(pkey_val,
 						     subnet_prefix,
-						     pp->sec)) {
-				atomic_inc(&pp->sec->error_list_count);
-				list_add(&pp->to_error_list,
+						     sec) &&
+			    !atomic_cmpxchg(&sec->error_list_count, 0, 1))
+				list_add(&sec->to_error_list,
 					 &to_error_list);
-			}
 		}
 		spin_unlock(&pkey->qp_list_lock);
 	}
 
-	list_for_each_entry_safe(pp,
-				 tmp_pp,
+	list_for_each_entry_safe(sec,
+				 tmp_sec,
 				 &to_error_list,
 				 to_error_list) {
-		mutex_lock(&pp->sec->mutex);
-		qp_to_error(pp->sec);
-		list_del(&pp->to_error_list);
-		atomic_dec(&pp->sec->error_list_count);
-		comp = pp->sec->destroying;
-		mutex_unlock(&pp->sec->mutex);
+		mutex_lock(&sec->mutex);
+		qp_to_error(sec);
+		list_del(&sec->to_error_list);
+		/* Pairs with atomic_cmpxchg() above: the entry is free again. */
+		atomic_set_release(&sec->error_list_count, 0);
+		comp = sec->destroying;
+		mutex_unlock(&sec->mutex);
 
 		if (comp)
-			complete(&pp->sec->error_complete);
+			complete(&sec->error_complete);
 	}
 }
 
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index d6eaa3fee66e3..448f7fc0a5c32 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1909,7 +1909,6 @@ struct ib_port_pkey {
 	u16			pkey_index;
 	u32			port_num;
 	struct list_head	qp_list;
-	struct list_head	to_error_list;
 	struct ib_qp_security  *sec;
 };
 
@@ -1930,6 +1929,8 @@ struct ib_qp_security {
 	struct list_head        shared_qp_list;
 	void                   *security;
 	bool			destroying;
+	/* Entry in the list of a PKey recheck that sends this QP to error. */
+	struct list_head	to_error_list;
 	atomic_t		error_list_count;
 	struct completion	error_complete;
 	int			error_comps_pending;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

