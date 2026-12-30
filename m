Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602478;
	b=wb7exAQAPU8stZAjrDIyWVqiB8pVIqGQb8mFvQ/dhUau0afESrA/HBrlamUqsH6rLIof
	 Ljbk32jXKB89/81i9Y3xVBlJBPnnZnTyE637dE8EhpHFo7iluYyYtLKv05/9R0Qtma7K+
	 ckG+EJTFICuLP1L8bny8Ij8bN9P1VdF+C+rCZs6mP9i1Ocd2NWg/Qq3lLtB7VQLZku7N1
	 eRGPL8UOiJayw5SEjd2SpVJyEX43Lahngsvzcyd5XQxYQelVMCFhQq1RrEpDMAwr4M+jT
	 7H60dePk99LFfoD2KDUugCXhobrTuxo4b7BeF9SH1+XuJ9LRocUTtZ2fZhwIpbFjiaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
	b=WOy+XhD1AzOfmh5fwgkcQ43lHzOyLC20PpzGhpUyQnl7GNpbgirnxiUXjLbqx82WazAd
	 thT6v4etJ9LdAjHYPADFkX3hT0/tWMy6pkSQK0kZig+0xFBIsDeUizg91NwPrMIFrNm87
	 79SZLDx1ZPPVmwcrI50h+W+AHHQWs5TCJQXE0GeClXOoRJ9RXMa+HdVWDQMiQoCx/PyPd
	 rCR0h6BPxK9uKKDdk1upJNV1IEylo8Oamd3dCp0Tx49vCoZe0n6qI5oiiW/x25Yi3Gzr0
	 zoJc8LrLT45GiuofKYsU93qtdr7qUh5+25S0YVyDmme+Hm1/jAajyRrxwfqzMKjzGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QJGZ4r/1";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA73606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 03:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJGZ4r/1
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f76bb5e893so57528965ad.2
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798602477; x=1799207277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
        b=QJGZ4r/1EIFFg4RSDv75QAQNi5/39gd9045KkALAXrprg5wQi60i8iewwKRqftNHtV
         uqWipzNyBN1BLI4E1KfepmudlKN1r/ttafslVBmC8ufP0L+EYzyda3W9MhlgKjf9JaCL
         uvRoY08LMOTYMowtF3Sk4q0hjZmT3XXkUga8AFl76MyoI1Oh9rySiZM7Yhi09jZKfY1q
         o+GMEEULRWiIffhEwyePqH/f/yawLfbS6ZM2lGwBcqULJFuQ0jAwXuFkgCbPpdZfIZ/w
         rJdVYJnrSYsGl8eN3rojgntdVMIYtD9rW2jUzF3Zo1eh08Dg3bWZoJ7KGR0Fv1vN1bIa
         +QJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602477; x=1799207277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ft8lsejtOKycEtfYPZeq9iuREXzGDNk6QXuaM4rU67M=;
        b=CJtYXNDLZbxWtVPHbYsCcbaUfU9K9x2Rrvw9sKdqiOF8bzgFWPGzwrK6RqvzqVCBot
         3f5qB4I3dwOg+os+bjhJOFEMVp20J2AGsA/nk24qmXlpQd8xEX96lf+J9/5dj4NChMkn
         e4kxWGCi6cvW4AuOPweNPLaihoHdISO23QQ7scpAS7qe9nFkiSBAdmqyiHfZ4WKJKa0O
         ikJzFcqwOFnngxys47LGQv0ZsoyrpQSaEc9+Q98ozL6dbFYC9ZWg1GEAFSsRVTvAImR7
         GRzLHMsFS9oIUE3O1FXfZOjL49mDc5rDVHvHmx87s4plDdXiis+ThPl5FpBPcbMuo2QS
         RpZA==
X-Forwarded-Encrypted: i=1; AL+hErFCt3ylWd/7qKXmDZvPvokmbU6RVtPnr+QYCI7faoE9k0qDVysNjND0n9SUk/3wf6jg31W8zpVbq/vD@vger.kernel.org
X-Gm-Message-State: AB4q+uFC+2eZZ4ZmqEM1IXT/x0nAu3N3cx4iK4r5SBleN2W5icwsjfwJ
	3/s8M/V/OdLIi3RPGQxsDGHjv2BKhowJ92smUkwvmQAzdRekwROlj8AU
X-Gm-Gg: AZFdTZdeHtoKTgaNBd5XTAJFFUPN3+MbHAhgIxOZtB0/7kL/+NS03b3/wz7RJMPKN8Z
	okd+jrhXM4EvK3h6a6PIXxaW14t4pzb9OrtC4tWFXHqiXHjr6bN38LkjxTdSuT2RdgwDxIHq6nE
	SWgT+JLJ3qQVWUiB9ZgaI7y9p+lOuwYxKMSuT8Es+cIWNx+ay+IWOYV392wtVogpe4BwjRzD3tn
	n9g6dSykrIoDfK4eK76scx/34bE6oHxJ3ToY/jTyiuPxsjJ9BTIhW0ZyESO334IGP9jk5nnMcky
	qA6QZjQahEZwXzwep8NB1QRWRl0VaNOQtuAftY4r4PnRnUeOVuhtyIM+gy6Rjmw4tjtx6WJLscG
	aH9RB9sXF3wGnUeSuLU77bWB16QlFucop014rLx8MtTFH/UK/LZsPvvD78tqc6ohxJ7EswRxcw+
	hTAxBsv90AVIR7zG3UNkpsOZSLvp0W2LxAosqw0zlj+g3J+PKBzr+nx56gTjhZaxxHg3Z9Yf0sX
	tN2Pzghrk+QP2fWTT07nPFEEU2oi1BPSuE4MNcjbZuKTyAvjNmiqPPH75/QqqPec2fR33g8SCFn
	W8z4Untp42TUKbqR2dr8Y7OPLMdYm4FdvCC9V95ezkw9VfQIONxTRgCim1VLsD6gg1gug+moeTK
	nbaCP4dbGRaq9sbvB8WND5kLynKwfze0weKDWvxUBQ+0KiQcEgzx/
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr202890295ad.35.1798602476639;
        Tue, 29 Dec 2026 19:47:56 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm23615816b3a.46.2026.12.29.19.47.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:47:56 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Norbert Szetei <norbert@doyensec.com>,
	Sean Hefty <shefty@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-rc] RDMA/ucma: Wake destination channel after ID migration
Date: Tue, 29 Dec 2026 19:47:52 -0800
Message-Id: <20261230034752.8811-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

ucma_migrate_id() moves pending events to the destination file, but
does not wake processes waiting on that file. An event loop already
polling the destination can sleep despite a migrated event being ready
until another event arrives.

Wake the destination wait queue after moving the events. Waiters
recheck the queue, so a migration without pending events is harmless.

Fixes: 88314e4dda1e ("RDMA/cma: add support for rdma_migrate_id()")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested on x86-64 in QEMU with rxe: an ADDR_RESOLVED event queued before
MIGRATE_ID now wakes a registered epoll waiter and a blocked GET_EVENT.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/ucma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/core/ucma.c b/drivers/infiniband/core/ucma.c
index c5ce094f91c4..2814472530c1 100644
--- a/drivers/infiniband/core/ucma.c
+++ b/drivers/infiniband/core/ucma.c
@@ -1740,6 +1740,7 @@ static ssize_t ucma_migrate_id(struct ucma_file *new_file,
 	list_add_tail(&ctx->list, &new_file->ctx_list);
 	list_splice_tail(&event_list, &new_file->event_list);
 	mutex_unlock(&new_file->mut);
+	wake_up_interruptible(&new_file->poll_wait);
 
 	if (copy_to_user(u64_to_user_ptr(cmd.response),
 			 &resp, sizeof(resp)))

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

