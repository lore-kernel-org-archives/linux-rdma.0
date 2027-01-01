Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818536;
	b=PY3rZo6bPIT/qbx0F+yxzBcnRWNvtVRLoZUDKEcTG069G87zjnqMGpHdbX/zpC5xluMa
	 xbQ3f8+DoNASxOCapX6u6vDYtNnHuWQGE9FN2d2VZ3zRB3u4iPT/dg9p1oPjNi2QlpEf/
	 3/e3/xxBCNlzPk9kb389pBueYPpUQuba/wLeC7zwZs0Zd4Lac/PsS25eef7mZBSck3KXK
	 TeVLVEWM6dY8MDm4for0ZfZraF9o/BCFl5aXjbcYojAgDV9kgTX7ysrv0YCd/Gbfahrdk
	 mWlgCNohuVktrFHX/k2SCK9+dilXlNuVQ8dX/OGgxaeHnvaOFHlMCPkHnx0H3dKJTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818536;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Yd3EXi/tKYnJr3myZXpXZ8e4BwC2ZYQybyhbvXo2/b0=;
	b=cZ9ob1kZKnAXGevbL8lY+3INgSbNC2rAhzKUCCQpHT+pXRhV6ip6zd790qPhPQ7COaNj
	 P3NKMhw3cooxmUBKZ5LnYQE5gw5K424za2KOREPGjRsll3/A23aOwdVPks+B+R6rjoi/4
	 l3reWKZn1tFolELspuBo4Ljdd8S17AmaQRUE5PxEZXWLQ6JqfwcBzpgChLyCASg5z3vcp
	 c5PfO/QKUeYym6gpOChotm0w55ScFu8MzfHlJYxgbarKAxnW/OdkQly3mtGBrUUYX7dYC
	 keZ1KUNk/4brK1G3sbp++n/gzJW1C1piKAvxzO3t3eNbXqCwKeKGC2cBD7zJ3nTqIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=b+o2zKji;
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B77D8606A686;
	Fri,  1 Jan 2027 15:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77D8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=b+o2zKji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=Yd3EXi/tKYnJr3myZXpXZ8e4BwC2ZYQyby
	hbvXo2/b0=; b=b+o2zKjiuYcUtFWVhA+J2GSbCB/aCCEhNbBW2r/zkRxQHfVH0P
	vMgWSIi6qZlt3Pzu5TT1q9QjQVBdQ7pvOdWGNJbJkfOUTeWEpXJkn0dFB8CYMzqy
	LqScNZy/3Wpf0Ml5MA0yPg81v/+hA4C4TbaEXuyYpwqynivvMh4KSkOAk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBnxbrYyjdrLD41AA--.14637S2;
	Fri, 01 Jan 2027 23:48:41 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	"Shin'ichiro Kawasaki" <shinichiro.kawasaki@wdc.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] RDMA/cma, irdma: handler_mutex deadlock and cm_node refcount underflow on synchronous iw_cm_connect() failure
Date: Fri,  1 Jan 2027 23:48:40 +0800
Message-ID: <20270101154840.6214-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQBnxbrYyjdrLD41AA--.14637S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZFy3uF1xKr4kAF1UXFyrZwb_yoWrGw4Upr
	ZI9rsxKr4vkF17ua1DAa1xWFyDZwn5GF4jyrn5ur1rA345A3WjyF48tr10va95Gr97X3Wq
	yFWqqF4YkF1UZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUy3x6UUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQAAsx

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential AB-BA
deadlock between RDMA/cma and RDMA/iwcm (inspected on mainline commit
ec4bfec84a86), and follow-up testing in QEMU showed a concrete
provider-side error path in irdma that triggers both a cm_node refcount
underflow and the cma/iwcm deadlock. Because this spans provider
contract enforcement in irdma and teardown locking in cma/iwcm, we are
reporting both observations together for your guidance.

Root Cause & Locking Cycle
--------------------------
Since commit aee2424246f9 ("RDMA/iwcm: Fix a use-after-free related to
destroying CM IDs"), iw_destroy_cm_id() calls flush_workqueue(iwcm_wq)
whenever cm_id_priv->refcount > 1. Meanwhile, rdma_connect() and
rdma_connect_locked() call cma_connect_iw() while holding
id_priv->handler_mutex, and on iw_cm_connect() error cma_connect_iw()
calls iw_destroy_cm_id(cm_id) while still holding that mutex.

If an iWARP provider posts an asynchronous CM event through
cm_event_handler() (incrementing cm_id_priv->refcount and queuing
cm_work_handler on iwcm_wq) before or while ops.iw_connect() returns a
synchronous error, an AB-BA deadlock occurs:

  rdma_connect() / rdma_connect_locked() [holds id_priv->handler_mutex]
    -> cma_connect_iw()
      -> iw_cm_connect() returns error
      -> iw_destroy_cm_id(cm_id)
        -> flush_workqueue(iwcm_wq) [waits for cm_work_handler]

  cm_work_handler() [on iwcm_wq, holds cm_id_priv->refcount]
    -> cm_conn_rep_handler()
      -> cma_iw_handler()
        -> mutex_lock(&id_priv->handler_mutex) [blocks]

Controlled QEMU Observations (siw vs irdma)
-------------------------------------------
We tested two in-tree iWARP providers in a 5-vCPU x86_64 SMP QEMU VM
(CONFIG_PROVE_LOCKING=y) on ec4bfec84a86 (no physical iWARP NIC tested):

1. siw over e1000 (eth0): Across 11 controlled TCP connect attempts
   (10 unmodified attempts plus 1 attempt with a kprobe delay/fault
   injection on siw_cm_queue_work()) where a peer listener accepted and
   immediately sent an active TCP RST (including 1 unmodified attempt
   where siw_connect() returned synchronous -ECONNRESET), we observed 0
   cases where siw returned both a synchronous error and an asynchronous
   CM event. (This limited 11-attempt observation does not prove siw is
   immune under all races.)

2. irdma (unmodified irdma_connect() + irdma_receive_ilq()): Using an
   out-of-tree module that manually initializes the irdma device
   structures, uses a kprobe to bypass hardware irdma_manage_qhash(),
   injects a form_cm_frame() hook that waits for synchronization plus
   an 80 ms sleep before returning NULL (-ENOMEM in irdma_send_syn()),
   and concurrently feeds a matching IPv4 TCP RST into
   irdma_receive_ilq() after cm_node is hashed into cm_core.cm_hash_tbl:
   - irdma simultaneously delivered IW_CM_EVENT_CONNECT_REPLY
     (-ECONNRESET) to iwcm_wq and returned -ENOMEM synchronously from
     irdma_connect();
   - irdma emitted a "refcount_t: underflow; use-after-free" warning on
     cm_node->refcnt;
   - lockdep reported a circular locking dependency between
     (wq_completion)iw_cm_wq and &id_priv->handler_mutex; and
   - rdma_connect_locked() (in __flush_workqueue()) and kworker
     (cm_work_handler() -> cma_iw_handler() -> mutex_lock()) blocked in
     mutual wait (triggering kernel hung-task warnings).

Design Question
---------------
include/rdma/iw_cm.h documents that clients receive no events when
iw_cm_connect() fails synchronously. Should this be fixed strictly on
the provider side (preventing irdma_connect() from posting events or
double-putting cm_node on error), or should RDMA/cma + RDMA/iwcm also
avoid flushing iwcm_wq under id_priv->handler_mutex?

Best regards,
Pei Wang

