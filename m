Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823921;
	b=frTCdeLCDemuhoNq3K0EdoH1FM9DcWk1Z8eg6IgrIBeRWCYQ6PxMJPf+gxWnURRauTcj
	 bmGYITIEIM4+wiNKGPDNzoAnnTK6HsePJ6O+AmtTw4pGL3m87gSMOVidzASXr1DU1nJBZ
	 JPzHarctcidm12bMk/1Xi5XCr9iFQdPhnskps9qcnXS6gqlPFhHCpDF7UCQoBITWavtgG
	 vZHxFr7spjNdVjBGd65/dWoKnboE8lh9r4oVtbtcPe9yg6xdIGi8BriDOLk1e0fRBTfHY
	 XJSPLGcBotOoAFi+BMKQ4U9CojsHhfZH90j3YcSKISRY9OaJDsHmwNi5IfrCOPeDJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823921;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rmLt0q+sV7R72w9BTnU/Xt0hK4KjkScuOTKdCTxed4Q=;
	b=C4Q3B2lkEnammQrDSqvdwxbGfik2Di4qis+TIfnGTF+aqlU/PMVIJcD1xsWu8Nr3w5Lf
	 VNWLFs7enbPKhKOY4rG9hrUaIGhls8Bb5qjbEmvQzeNXS6WnhvSWY7QPh+RzdjPDbeaxK
	 GQKgOXduxNcHygOVFjbBGSqek7fRXTuvWrm1yHqAR/O+ceL/Mf6pff8ZOs8gCZ7cWqOXB
	 3U/cNasq0GVOnMcK8yrPe1NQHLVbotRF1IZs9HZVyim62JYltvWOqMwXw1Z75mZ9IoW6r
	 KB7A+MruUyV+Sv0RA9UbzcBqUn/b/AhAFf23O4DDfUrVCwyLoKDYcrl887P1D2z45Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=MLhDyLF6;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2448F606A31F;
	Fri,  1 Jan 2027 17:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2448F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=MLhDyLF6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=rmLt0q+sV7R72w9BTnU/Xt0hK4KjkScuOT
	KdCTxed4Q=; b=MLhDyLF6n8ldqlIzbmhPy063GOiwHMO+G11Gx784PtQgxk03SM
	RK8Ce+QnJh0tNk4fzzUD4HnQWQ9LPpJ3SOhrVil7CpaMnNPNuwHeVN6gB5qiqLrc
	eMreM/kV7pHSXwoooMGfOUl0X0BVuvn/WmXulYj2bLCw/CsffSTLwT2CY=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBnxbrn3zdrbV81AA--.14859S2;
	Sat, 02 Jan 2027 01:18:32 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Moshe Shemesh <moshe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] net/mlx5e: devl_lock deadlock between priv->wq health works and channel teardown
Date: Sat,  2 Jan 2027 01:18:26 +0800
Message-ID: <20270101171826.14495-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yQQGZQBnxbrn3zdrbV81AA--.14859S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuryrJF18WF18CFWkAFWrKrg_yoW5WrWDpF
	W3Xr9rGry8JFyFqFnrXrs5AFZrtw4rJa1UXF1fKrn3Awn8Ar1vvrn5tasaqFW5ur9Fg3yq
	vwnYqFyvq3yDAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5t-PUUUUUU=
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQQTCWs204CXMQAAs3

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/ethernet/mellanox/mlx5/core/ (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
a controlled QEMU setup. Because decoupling all six health work items
from devl_lock spans multiple queue/reporter paths and recovery
semantics, we would appreciate your advice on the design of a fix.

Root Cause & Locking Cycle
--------------------------
Since commit c90005b5f75c ("devlink: Hold the instance lock in health
callbacks"), manual devlink health recovery
(devlink_nl_health_reporter_recover_doit() ->
mlx5e_{tx,rx}_reporter_recover() -> mlx5e_health_recover_channels() ->
mlx5e_safe_reopen_channels()) holds the mlx5e devlink instance lock
across channel deactivation and queue closure, synchronously waiting via
cancel_work_sync() on six work items queued on single-threaded priv->wq:
  - priv->tx_timeout_work
  - sq->recover_work
  - ptpsq->report_unhealthy_work
  - rq->recover_work
  - rq->rx_timeout_work
  - c->icosq.recover_work

Concurrently, those six work items execute on priv->wq and call
mlx5e_health_report() -> devlink_health_report(). Because
mlx5_tx_reporter_ops and mlx5_rx_reporter_ops provide .dump and .recover
callbacks, auto_dump and auto_recover are enabled by default, so
devlink_health_report() acquires the same devlink instance lock:

  devlink_nl_health_reporter_recover_doit() [holds devl_lock]
    -> mlx5e_safe_reopen_channels()
      -> mlx5e_deactivate_priv_channels() / queue close
        -> cancel_work_sync(...) [waits on priv->wq]

  health work on priv->wq (e.g. mlx5e_tx_timeout_work())
    -> mlx5e_health_report()
      -> devlink_health_report()
        -> devl_lock() [blocks]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module registered a port TX reporter, held devl_lock(),
queued mlx5e_tx_timeout_work() on priv->wq, waited 60 ms, and called
mlx5e_deactivate_priv_channels(). Lockdep reported the circular locking
dependency between devl_lock and priv->wq work completion, and both
tasks blocked across our 4.5s watchdog window.

We exercised only the TX timeout work in QEMU. We checked the other
five work items by inspection. We did not run kernel selftests or
test on physical Mellanox ConnectX hardware.

Design Question
---------------
How would the maintainers prefer to break the devl_lock dependency
between priv->wq health reporting and channel teardown (e.g., offloading
devlink_health_report() off priv->wq, or restructuring health recovery
locking around channel reopen)?

Best regards,
Pei Wang

