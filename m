Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922378;
	b=mtK2ToI6dQQnoVU8lkZbBEKeSwuGqHhKZSoxgeNlC1JAP0RwusFf2ZHV8AKx/R11rjE0
	 7hnSSnpkPOq9X4nXXFP+ynjJsN/xqZrjk0mNvZFWakK2hYvl+PWgnxF7h2YGxyJVDCyxb
	 1VKutGRWbC4jJuzLtV9WOCqpJuaYlV7tO4KW8ezWNOPc3OHMlzlj9mqvL0GR3qhKvKydb
	 3BnFzp5dU+ubffsDPS2obqQtv3lbuY4giFm3hOzYQOyvcKlv4ht+jXYgY4zdW7CAq3fOe
	 ZyHXluQHrFBRWm3aB1xek+FEAQW2a8W+W3W3IjL7wNpIaynfh8+LUjn0ExGG6jeyY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922378;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jQmXf1yfS7T4wOSBALjk6AZGFfaQfZ/KlojtViZS6go=;
	b=iQECkaMg5W3MalLw0lsYkxiZJZ8NLRn0MQWfdpkGmOo+kiRqcwV9dq7+iimTI+NvAqk2
	 YQVumI41ISZNk+ZbK5YBa++8+5JD8MWvDI/kt6msH51QwDjM9uGrVAGV7upuR4M3RYf6E
	 1Ue0Krk31Nk8Nvk/NjIHor0Suge8hRnUmWZTo7tREhzQsfo4NDdpOGPBl0n8fd/f7YWvm
	 /d8AXRxvIldYc7vRAY31FI9S6Vpzi8E+KfQwD3lyZA42Fon5eEFdQKa6n4THCjURYEhzu
	 mhFSDdwg7ONHoAiHwieA+1gZmj7gaw9Sm1OfwabGInCdk4gnpAgu3fWpc5hNrv9tkRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B4AjoNbU;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54096606A337;
	Tue, 22 Dec 2026 06:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54096606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B4AjoNbU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=jQmXf1yfS7T4wOSBALjk6
	AZGFfaQfZ/KlojtViZS6go=; b=B4AjoNbUXWwddoTvWotnYNwUqTSjoaRcdSPdG
	fN83wSzdXiCybNRBoJo0ClKmE9QJzK1yheRuYgH+9UexkpWdy/f8goTXU7zDSpoC
	vc1JWBVYxXQoCGWcuAQAqRw+7qj4ZEtcEdOfuVL5Ctt3qMGEDjy537mKbfUQl4W5
	6zYzlY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAH_RdHHipr4mmMAA--.32796S2;
	Tue, 22 Dec 2026 14:52:55 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S8;
	Tue, 22 Dec 2026 14:52:53 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: hidayath@linux.ibm.com
Cc: Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>,
 "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] net/smc: fix abort_work termination in smc_conn_free()
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231621.288180.17631965260692884054@whu.edu.cn>
In-Reply-To: <20261006073550.1595003-1-hidayath@linux.ibm.com>
References: <20261006073550.1595003-1-hidayath@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAH_RdHHipr4mmMAA--.32796S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1rKrWUCry5KF1kXFyUtrb_yoW8Cw4xp3
	y3W343AayDt34FvFs8J3WkuFykuw1qgF4UCr45Jr1kJ3yrWr1SkrW8Zwn09F4jkwn29rnF
	vrW8Wr95ua15A3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvvb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE-syl42xK82IY
	c2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxUbT5lUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUfzAAAsn

Hi Hidayath,

Mahanta suggested sharing these notes from a recent review of
smc_conn_free() vs smc_conn_abort_work() on v7.4-rc4, in case they are
helpful for the v3 rework:

1. Why dropping lock_sock(&smc->sk) inside smc_conn_free() is unsafe:
   - Several handshake abort paths invoke smc_conn_abort() ->
     smc_conn_free() while holding both lock_sock(&smc->sk) and a
     pending lgr mutex:
       * smc_connect_rdma() holds smc_client_lgr_pending across
         connect_abort -> smc_conn_abort() (net/smc/af_smc.c).
       * smc_listen_work() holds smc_server_lgr_pending across
         smc_listen_rdma_init(), smc_find_rdma_v2_device_serv(), and
         smc_listen_decline() -> smc_conn_abort().
     Because both functions acquire lock_sock(&smc->sk) before
     smc_{client,server}_lgr_pending, temporarily releasing and
     re-acquiring lock_sock() inside smc_conn_free() inverts that lock
     order.
   - Dropping lock_sock() after setting conn->freed = 1 but before
     smc_buf_unuse() and smc_lgr_unregister_conn() also exposes a
     mid-teardown window where another lock_sock() holder can see a
     connection still linked in lgr->conns_all with buffers still marked
     used.

2. Lifetime considerations with non-blocking cancel_work():
   - If smc_conn_free() uses cancel_work(&conn->abort_work) and
     smc_conn_abort_work() is already running (waiting on lock_sock()),
     both the smc_sock (for lock_sock(&smc->sk) and conn->freed) and
     any lgr/conn state touched before the conn->freed check must remain
     valid until smc_conn_abort_work() returns, including on handshake
     abort/retry paths where the socket may proceed to teardown or
     re-use.
   - Balancing the sock_hold() reference taken when queueing abort_work
     whenever cancel_work() returns true (i.e. cancelled before running)
     is also needed to avoid leaking the socket reference.

Hope this is useful context for v4.

Best regards,
Keqin Zhang

