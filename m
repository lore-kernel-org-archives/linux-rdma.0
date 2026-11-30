Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050233;
	b=GOJPo+IJNGDTTirmuQUeyV/eAytHr5gv8ROLq30YYnC9iTFYwaqOfRKwrbFp3Q/1pZLl
	 hIPusonculr7EcA0GZFZsD6+/rZSqTZZkCVM9qY907xzmZr/yyBZbdHDcak9VTO2apb+S
	 0IYf1CzB+8VCAQCxJcvFytCiG+nv2hxU66tdEZnR48uROXwefX3VFb68fFtIarE+MVOUV
	 QTWpCXfUkpVRQ++97Rzunkfrnn2xTiGUmwvyaAkN60hRSlt6sRDW84D1jbcxW1riaFaK2
	 kgN85VTeaHR956886TShYL/OBFum6eJOkjVsmQ85liTXjQ54wUXbX/tcto9+CTzegXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B0B0wSHJ5vjknORh+V6QdK+ooXOq3/1az0+gbryey+w=;
	b=P1Kaj1AqJtxV4RHmVAjPjXzUFJHCUj08//16v3J3LSR1FLVfBPsP92WJA5lb79j8+Bm2
	 oymxRr/Ww4imjSMw+/+Tp+FIdS85fMPBMvIwWzhhiveqUh5wLkMMTEzdFFCSvck7qMaxi
	 Xbo7a83pv2kdSuhLSIiXVyowJoPFs3nMPWvsXCh93h8Oy46LcjX6dtwMwigUGAM0OI6ZF
	 wlALjt+YtM+mmShYRo8r7eyfTmSTsLQTytMt6LBSOtr0zI87FeYMobSDSh1LzXv9fKnjO
	 ux632eaMqZXHUyCoLwrRmjqPnI1DgtlBT40tZObDLiMqsGuUAv1GLomvjOaiUnsjsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs75bX35;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC52606A336
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 14:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC52606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs75bX35
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so5052698b3a.2
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 06:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050232; x=1796655032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0B0wSHJ5vjknORh+V6QdK+ooXOq3/1az0+gbryey+w=;
        b=Rs75bX356aRKYjcWSEJcJJtH89SPbiDTnzf9LlepZs46h9YP/FnEEUdbez3tS5bTcY
         ht3Toxuk4temvlNXh7nNjjqKD6sGTahywGXt4Z3bbIRso7BlFReZbD96nl7qaByGJGWH
         Movh5Iep2ysuI3yep5M/JJpa2R2Dg2frkufrbVipM5AJC/OoFVOkQdnfAvqG+IM1ca/b
         ax4pR503N2LSHfUAHNaP42V1OlHoLjSyBSEke+0403TGfOFLGtzvww9huQeDHMAq+Sp1
         +a1xn8+M5xaeQqtMEG1djXu+fwIm5VDl0Js31HOXxHqByTGwp7Gt1H4TTHH2fW4xsHZC
         YqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050232; x=1796655032;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0B0wSHJ5vjknORh+V6QdK+ooXOq3/1az0+gbryey+w=;
        b=l5MIhDMcWyGEG6Zp4/notPp06d0sO6int1YxApjRRt3+xtDoyYk/KhKZjPGJKcIgHn
         Hn2lIwlHUoTwVklJFngHlIc2EswQVDg81LSJx0zlLtb/vuULADkOu8pPZse0SamrbGdo
         G5TKeyweGkNeMTto4yi8Nx+JjRsW0uie6VT6B99hossHOaQu7z/ooykzs+ZmWEaY7/rS
         C98MEJhyMK+i+2z0Rp1Kvao3onw5lB52HQa4OueXNHldPe7EbdBrty/V5/iQk0QVA/IV
         llEDpRxtGLXmG2+vHha68j9kSbrIYC6lfJ3tbReINpc37/Gv6K4mo/MShe6kWcfSR++o
         +d0Q==
X-Forwarded-Encrypted: i=1; AL+hErHTbVCqu9GSb46Rn+p8Phd5C2sGJfCojC9MlT0Y0qkBP2V05hCtbWfOwWn/36p6hUYRuLVw19nZ16J3@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rqn6pxGkBoCcvcDOEok8YHxQn3/cKcAQk5upxGhgKgjZcFi/M
	k3AH5houLDmkzWcyme06sK/zjoYRdVhqBLtVt6Mww+hsxd6+0FD7FG7G
X-Gm-Gg: AZFdTZcONEN8rWQWRJiEplvdnTEtYedCQOtRdp3p5M6zdm7gpVU4ABHizUsof91XBib
	s34ZxGM03tlp6Reb2z2KVrob6WAQBriZxb4KU/lHTAzTzfBoocSUElSomj/284wXkGd1QM5MwD4
	K0qgKFaSc1yPKtxhHzdecR+/zBmOL23JshgvU2yW2FpGG53LPBCae+gzjvDJuVN+uOKiTyxuD7c
	cqrvENKewgjahUm40pgIHOfO4LwYAzHUE8CLspWaKphQjGcYZjLd8jyogVI58MHc490rU8NCtDc
	EAwd30qHMCf3ZbRRMaO5KN/MPbdn/lBLgqene8GnLKqmSyEADDyQnY/j5gZ/xnK5/xEkI6uFzOm
	dKF/EOl+B11LR9IBkcRvRh1iiOrPWGeIkraP7DhjJ5xO79If+ghlmWlGoqaEF8xYtN/SjqGyuZt
	RhiS9GGrw6xS0wVJ2h4Hl1w1YuRSbkJw+Ct/DCYW4ywUfoCtzTWGikHmQ0N/xocRO3Tw69rERHf
	zkYHMDJhnNEmjF7BDhu1TkEwbOz7QLsSrNWDtNaLkZaZK2Tb5HYVdjv8o9nN7yfCsmZPX1nMC8i
	wxc4gf+EYHgFPTtcNYkcev0SCyaGS6Cl
X-Received: by 2002:a05:6a21:6f89:b0:3e2:7225:d14b with SMTP id adf61e73a8af0-4014c94c9famr35579326637.72.1796050231794;
        Mon, 30 Nov 2026 06:50:31 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d45c:2e1e::498:28])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm18398602a12.22.2026.11.30.06.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:50:31 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: Allison Henderson <achender@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Santosh Shilimkar <santosh.shilimkar@oracle.com>,
	Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org,
	syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com
Subject: [PATCH net] rds: free zerocopy cookies when the socket is destroyed
Date: Mon, 30 Nov 2026 21:50:25 +0700
Message-ID: <20261130145025.123903-1-ngocthang2710.1999@gmail.com>
X-Mailer: git-send-email 2.43.0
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

rds_release() frees the zerocopy completion cookies still queued on the
socket, but more can be queued after that. A cookie is only queued when
the last reference to its message is dropped, and rds_send_drop_to()
does not wait for references held elsewhere:

 - over loopback, the receiver's queue holds the message itself, so it
   outlives the sender if the sender closes first;

 - rds_send_xmit() holds a reference to the message it is sending, and
   may be running in a worker or in another socket's sendmsg().

rds_message_purge() then adds the cookie to the closed socket and drops
the message's socket reference. Nothing empties the queue again before
the socket is freed, so the cookie is leaked:

  unreferenced object 0xffff88812a3e1880 (size 64):
    backtrace:
      __kmalloc_cache_noprof
      rds_message_copy_from_user
      rds_sendmsg

Free the cookies in rds_sock_destruct() instead. Each queued message
holds a socket reference until its cookie has been queued, so none can
be added after that. The purge doesn't sleep, so it is safe in the RCU
callback that destroys bound sockets.

Fixes: 401910db4cd4 ("rds: deliver zerocopy completion notification with data")
Reported-by: syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b3f058b8e3b0d80d5bfb
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
---
Testing (QEMU, 4 vCPUs, kmemleak and PROVE_LOCKING, on net e2fb9368a416):

I used my own test program rather than the syzbot reproducer. It sends to
a local, non-127/8 address, so the sockets use TCP but the connection
uses the loopback transport.

 - Sender closes before the receiver reads, 51 messages. This needs no
   race. Leaked cookies: 51 before, 0 after.
 - 8 threads that each open a socket, send to it and close it: one run
   of 400 sends, then three of 40000. Total leaked cookies, including
   the 51 above: 2243 before, 0 after, in each of three boots.
 - Cookies are still delivered to an open sender: 100 of 100, both
   before and after the 40000-send runs.

Lockdep reported nothing up to and including the 400-send run. The
40000-send runs then hit "MAX_LOCKDEP_KEYS too low!", with and without
this patch, which turns lockdep off. The trace points at workqueues that
__rds_conn_create() allocates and destroys, so it is a separate issue.

This does not apply directly to linux-next, where net-next adds code next
to the line removed from rds_release(), but a 3-way merge is clean.

 net/rds/af_rds.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/rds/af_rds.c b/net/rds/af_rds.c
index fb6b8ddb2d111..2e4d7888c9851 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -78,7 +78,6 @@ static int rds_release(struct socket *sock)
 	rds_send_drop_to(rs, NULL);
 	rds_rdma_drop_keys(rs);
 	rds_notify_queue_get(rs, NULL);
-	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 
 	spin_lock_bh(&rds_sock_lock);
 	list_del_init(&rs->rs_item);
@@ -672,6 +671,9 @@ static void rds_sock_destruct(struct sock *sk)
 
 	WARN_ON((&rs->rs_item != rs->rs_item.next ||
 		 &rs->rs_item != rs->rs_item.prev));
+
+	/* Messages hold a sock ref until they have queued their cookie. */
+	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 }
 
 static int __rds_create(struct socket *sock, struct sock *sk, int protocol)

base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.43.0

