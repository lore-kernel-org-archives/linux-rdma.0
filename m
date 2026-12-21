Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872090;
	b=H9pPBD0a7kX+69fRhxUgZf2esSazB7qd84zx6kwXxpBR2+YO0l5zFcqnwwmUkJo3vNlR
	 knl96dpNcLPYUpYpuDyGTY6iBILcsAWj3n+2odr6awj1ELQnWtQI44btLQxf0HNkxH7su
	 mJscHzqezKP3+L/HO6Z5UGMmc7jvuK1A4VDFIhFCScWFD2GMcAjwl8NYYDuVyhxQwkmnQ
	 +Puq66WdwgLVUvLCB2aV89QhborYp6/BbaClXQgXD6wKPXfIY0scZIejBLXjrhUnLCqiK
	 Wh/cpCGcGtmNPqrFZQe6w05KoXKkxnOoH1qS7a8yh/Fq/Njbp4MqECBz4ooN5aihquQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872090;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vZ+oXCJgK+g3pt1Ykfk9ldfePMqNeol/7w/xtubljMg=;
	b=PL7VcB0p20131vCa6P6YfE6kRO4dVvbqLUPo2B6NSu23AW+zmT0KT9YnDABoJdCpV6JK
	 mvna8GvBIHuR8pfikpRGjhW3XN9+bV13fj3cL1xbpweBplTOzItcrJaHQaPmuoDmORqHA
	 bnBbq31Xknndzk63i7gtHOPAhHsvRckqqAD4v6Vpwlcj0SpzPyavkotd50gkPXGfdHgxr
	 00KpQkn0gK4rPAcU5VJhYpXC9r7+kE3R9IzGfRhPZEblamkT5jl5J+IpbWAMZsQvGejaB
	 cyVe/0Vo3eHOHEC77Dr+Ik+EZVQFlcaz4A2wtQia/CYQSRUfXZ50WVFLXoS+xkNtbrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QH8S1XU2;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FCD4606A31A;
	Mon, 21 Dec 2026 16:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QH8S1XU2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=vZ+oXCJgK+g3pt1Ykfk9ldfePMqNeol/7w/xtubljMg=;
	b=QH8S1XU2Y8YT3/Ts58cI0SME8lykpkxwOwvTmujuU4eorQdk6WIwGGMMkgajSU
	kpPAOXrqTLfIXLcCa8MJBIWRVG8ZpvzgO7NJDHmC/CGpJKF/Jr+jqxYhJ27cb1TA
	nk2pODczkNSeRwUGDx130oVJVXrwfdMSZmyNPZ4D/qN1s=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3rxrUWSlrzYiLAA--.47259S2;
	Tue, 22 Dec 2026 00:54:45 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wDX31vTWSlryEUyAQ--.47980S2;
	Tue, 22 Dec 2026 00:54:44 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Yishai Hadas <yishaih@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG] RDMA/mlx4: mcg_table_lock/group->lock deadlock in mgid0 relocation
Date: Tue, 22 Dec 2026 00:54:43 +0800
Message-ID: <179787208340.243262.13477837722830181987@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgB3rxrUWSlrzYiLAA--.47259S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXryDAF1xAr4rGFyUKry3urg_yoWrCFyfpr
	9IgFW7Jw4rXF10qr4qvayqvF48Xw1FqrW7Jr17tFs2yFnrZr1FqF1UKayxtFW5GF97AFsF
	vF4Y9rW5Cw4j9r7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij
	64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_
	Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	jJSdkUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUCRQAAsz

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock in drivers/infiniband/hw/mlx4/mcg.c involving
ctx->mcg_table_lock, group->lock, and cancel_delayed_work_sync() on
group->timeout_work (mlx4_ib_mcg_timeout_handler).

I am sending this as a bug report rather than a patch because fixing it
safely interacts with mcast_group lifetime, refcounting, and
workqueue cleanup for mgid0 groups.

1. Lock order and deadlock cycle
--------------------------------
Across drivers/infiniband/hw/mlx4/mcg.c, the established lock order is
ctx->mcg_table_lock -> group->lock (for example in release_group() at
mcg.c:442-443 and clean_vf_mcast() at mcg.c:1240,1243).

However, in search_relocate_mgid0_group() (mcg.c:746), when a GET_RESP
with an all-zero MGID (mgid0) matches a pending entry on
ctx->mcg_mgid0_list, the error-cleanup else branch calls
cancel_delayed_work_sync(&group->timeout_work) while holding both
ctx->mcg_table_lock and group->lock:

  mlx4_ib_sqp_comp_worker()
  -> mlx4_ib_demux_mad()
  -> mlx4_ib_demux_sa_handler()
      (drivers/infiniband/hw/mlx4/mad.c:425)
  -> mlx4_ib_mcg_demux_handler()
      (drivers/infiniband/hw/mlx4/mcg.c:882, :900)
  -> search_relocate_mgid0_group() (mcg.c:746)
    -> mutex_lock(&ctx->mcg_table_lock) (mcg.c:753)
    -> mutex_lock(&group->lock) (mcg.c:755)
    -> [new_mgid == mgid0 branch]
      -> cancel_delayed_work_sync(&group->timeout_work) (mcg.c:788)

Meanwhile, group->timeout_work runs mlx4_ib_mcg_timeout_handler()
(mcg.c:539) on ctx->mcg_wq:

  mlx4_ib_mcg_timeout_handler() (mcg.c:539)
  -> mutex_lock(&group->lock) (mcg.c:547)
  -> [MCAST_JOIN_SENT / MCAST_LEAVE_SENT]
     mutex_unlock(&group->lock) (mcg.c:554 or :570)
  -> release_group(group, 1) (mcg.c:557 or :571)
    -> mutex_lock(&ctx->mcg_table_lock) (mcg.c:442)
    -> mutex_lock(&group->lock) (mcg.c:443)

Two deadlocks arise if mlx4_ib_mcg_timeout_handler() is running when
search_relocate_mgid0_group() reaches mcg.c:788:
1) Self-deadlock on group->lock: mlx4_ib_mcg_timeout_handler() blocks on
   mutex_lock(&group->lock) at mcg.c:547 while
   search_relocate_mgid0_group() holds group->lock inside
   cancel_delayed_work_sync(&group->timeout_work).
2) Lock-inversion deadlock on ctx->mcg_table_lock and group->lock: if
   mlx4_ib_mcg_timeout_handler() has already released group->lock and
   entered release_group(group, 1) (mcg.c:557 or :571), it blocks on
   mutex_lock(&ctx->mcg_table_lock) at mcg.c:442 while
   search_relocate_mgid0_group() holds both locks inside
   cancel_delayed_work_sync().

2. Why a simple lock drop is unsafe (lifetime/race considerations)
------------------------------------------------------------------
Simply dropping group->lock and ctx->mcg_table_lock around
cancel_delayed_work_sync(&group->timeout_work) at mcg.c:788 exposes
additional object-lifetime races:
- In mlx4_ib_mcg_timeout_handler(), the mgid0 branch at mcg.c:559-562
  calls kfree(group) directly without removing group from
  ctx->mcg_mgid0_list or checking group->refcount.
- In search_relocate_mgid0_group(), after unlocking at mcg.c:794-795,
  line 796 calls kfree(group) directly without cancelling group->work
  (mlx4_ib_mcg_work_handler) or using release_group() / refcount
  synchronization.

3. Possible fix directions
--------------------------
1) Detach the group from ctx->mcg_mgid0_list under ctx->mcg_table_lock
   and group->lock, mark it aborted/closing under group->lock, release
   both locks, and then synchronize/cancel timeout_work (and group->work)
   via unified refcount-based teardown so neither timeout_handler nor
   search_relocate_mgid0_group() can kfree(group) while another context
   holds a reference or lock.
2) Ensure mlx4_ib_mcg_timeout_handler() handles mgid0 groups via the
   same list removal and refcount teardown under ctx->mcg_table_lock ->
   group->lock rather than calling kfree(group) directly at mcg.c:560.

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4. Any guidance on the intended mgid0 group
teardown model would be appreciated.

Thanks.

