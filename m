Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860360;
	b=5XoA6+ykca+nRokP7ZF057NAVm2/MCAtg1/1iuEHXaO/FYEzAu0ory4yCDU9WJcb2pEy
	 X6xUS8d5YMwmbz8Mhx9avUZEoisIn1TffAyh6RXOZ9WR8CSLoZ5ZaxaXpq3KpzWPTLnlG
	 y5eo0+MHgvcipyOQO8twg90S0z2LgzvRBlBA5fiwubjkcGvDO6N0Y1dL1z9jGjxfwgTnK
	 8bLXMqfDCTxWYto9Ncy6OtAJaiMqymZC06S9oylDqgqzEtRfsyFioi/Bvh6jntpPPkP+i
	 qzEG69154NjEjoUUkk9ryXVWXDstFDLOXikCwauebwYNtFf0MM+9oWBROslz+34Si3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860360;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eZHff2Okk5lp5Au1CQP/irQC5j70/q9zAs0UraUkQX0=;
	b=VQWP4QJssHO7pwdsnqmSl2J0+ZD/gx/QmdpyS9JloSLj4W6l9Laf7GEiGltt/Qi0Qhgu
	 dSs6NVNyB3Zr6WZQfddT9HIt/KLOdhUdS7xEZd2y+cAU9bA2+q0bv7Re2OF3SuO1lFxWn
	 EYrKBrQKCqC5gQdyZd2I9wsymN+dANCz6k8Z0tM4AgvSdQ2b39m+ebJi4Qvu64yLjhkE5
	 oMXK5qQsM5+xah1ZXucSLvXVX0O3KG0YIg57JkvulVOzFbdXvTB0HKsXnXfqZUVnntjC4
	 NbpBPk5ZbtfGop1ho1rTg4+RU+KXyap4oMVPd1HB1yXcTT4FXfEqVknZjaclEeL0Opg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JpbxBdhl;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8CEA606A69F;
	Mon, 21 Dec 2026 13:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CEA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JpbxBdhl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=eZHff2Okk5lp5Au1CQP/irQC5j70/q9zAs0UraUkQX0=;
	b=JpbxBdhlfRoaFT8bzGunUrEOlvzXs2O/3//wUeop8hUI3x/QzScHVLUx1CRo6z
	u1l0vgcht2Ub1XZcIbbFKBTwJftHQ9JUn6bIvt2RmEBeqy+OUViFG+IuOpD4iwvn
	aWl7WvrUsEnDiqjnC101GNv0rhcB3ugIi+DzrWcFlITEk=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgD3ph76Kylrl6++AA--.45032S2;
	Mon, 21 Dec 2026 21:39:06 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnOCj2KylrF5wxAQ--.17078S2;
	Mon, 21 Dec 2026 21:39:03 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
 Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] net/smc: fix smcd_dev_list.mutex deadlock and report
 abort_work deadlock
Date: Mon, 21 Dec 2026 21:39:02 +0800
Message-ID: <179786034284.243262.2688210120634045599@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgD3ph76Kylrl6++AA--.45032S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoW7Wr4rKFyxWw4rZFyUXry7Jrb_yoWDZrc_Wa
	4Fy34xuw4Yva1aka4UAa1rA3yrK397ZFy8Ka45GrWvk398Ar13urs5GF93u347JF4YqFnx
	JrWakrsak347XjkaLaAFLSUrUUUUeb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbS8YjsxI4VWkKwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jlXd8UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU6UgAAsx

This two-part thread addresses two workqueue cancellation deadlocks in
net/smc/smc_core.c:

  1/2 (Patch): Avoid holding smcd_dev_list.mutex across
  smc_smcd_terminate_all() in smc_lgrs_shutdown().  Terminating SMCD link
  groups cancels smc_listen_work synchronously while smc_listen_work()
  acquires smcd_dev_list.mutex.

  2/2 (Bug Report): Report an AB-BA deadlock in smc_conn_free(), which
  calls cancel_work_sync(&conn->abort_work) while callers hold
  lock_sock(&smc->sk), whereas smc_conn_abort_work() acquires
  lock_sock(&smc->sk).  Because releasing lock_sock() inside
  smc_conn_free() inverts lock ordering against smc_client_lgr_pending
  and smc_server_lgr_pending in handshake abort paths, this second issue
  is submitted as a bug report for maintainer feedback rather than a
  speculative patch.

Keqin Zhang (1):
  net/smc: avoid terminating SMCD link groups under smcd_dev_list.mutex

 net/smc/smc_core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

