Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860363;
	b=3peqIGP7MozlmlIuErbn996j3Znjc6Rwlif3Fc5Tw6qlnQADEd/cDtepuNHVr2HSzMUa
	 ltcDEzIBsGNid21lzh3d7lF5PmTVBY3mNa+ozaFq1qT7D0HLpvghCPXfWOPAJCrY3g3GN
	 5Z1J71d2vp7d5opEBLYKInZsCtNxqVbvEjF0b0UCoRrp7H7Kxoo5dvZs/PAnxpQmF3xo2
	 3zOURJQ8C3HLsUbwITXGVPUxOxfEKOyLpSVdQ/3NiwXbW8YNMGFuiG3l9LnLwirbp0cwL
	 874bzpQ5/cu1uGE658GM3Lg90gMdGQzR5hDhMc3UZhyuGiVGepmrtOuoj6QHeUYb3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QSE+gDmxCZvmkb1g2ufyLZs4ZK7SjIbVxfS5P8XglLI=;
	b=DoW8U+baTqUyEDcEHEsk3x9r/rwOGx9Cuo+voYpn7GJzkaPomG16+q1Stci3J+y/FHk2
	 fdaZT+g5Qwk+HgqlLmCl8yE5k+ayhPSyPlb71+iu+sFpj0XGUSw1Tq1iTK2nDmK226bWo
	 qnlFDYmJ/ygQAtpOhpV8gVWgKJAV7pJ+zZ78gZljQt2GU34c6au5NHlZ6b0Cc5ipQJ+68
	 kvrSZPt82h01D1ztlwFTmQZ0SZ/JJzptslQLMHetCiioURCklSh9Gl52O/2xY6DshFlmW
	 xFreMvXsshVs0ix4MI/VDg8c6GS4LITUe+7GfnSaC+yCPEJkPxhZi6z2xNCeucwvOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gl0XUpWT;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CD05606A681;
	Mon, 21 Dec 2026 13:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD05606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gl0XUpWT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=QSE+gDmxCZvmkb1g2ufyL
	Zs4ZK7SjIbVxfS5P8XglLI=; b=gl0XUpWTB6EbyZSNYqdHtWk+1WBunnak8Q1SM
	7NGhOF2+QmsBW2ReUsFVU6bXAmJ+jxrhAi4gOMhDYbweYQjqu/Yuf+1NIa/LV1wO
	e45G1h8dalqXH0yf/+VGKnJ4IyCGDOd+Zjg74BMd4+Ekq62uok2RcWBjDAMZuW/F
	n3dJ58=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXjRgILClr4EyLAA--.35807S2;
	Mon, 21 Dec 2026 21:39:20 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnOCj2KylrF5wxAQ--.17078S4;
	Mon, 21 Dec 2026 21:39:16 +0800 (CST)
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
Subject: [BUG 2/2] net/smc: deadlock between smc_conn_free() and
 smc_conn_abort_work() under sock lock
Date: Mon, 21 Dec 2026 21:39:02 +0800
Message-ID: <179786034285.243262.9892116966995912953@whu.edu.cn>
In-Reply-To: <179786034284.243262.2688210120634045599@whu.edu.cn>
References: <179786034284.243262.2688210120634045599@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXjRgILClr4EyLAA--.35807S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXryDXF4xAF15CrW3Jr4fKrg_yoWrWF1Dpw
	nxG343A3yDJFy5ursxJa18XFyDZw1qqF1UGr4DJr1kA3yrCryUAF4xZr4v9FWDta4Iqrna
	vr48J34Fvan8Ar7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jlXd8UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU6aAAAsL

While auditing workqueue synchronization in net/smc/smc_core.c against
Linux v7.4-rc4 (7cd8495c0f16), I noticed an AB-BA deadlock between
smc_conn_free() and smc_conn_abort_work() on the socket lock
(&smc->sk).

I am sending this part as a bug report rather than a patch because
temporarily releasing lock_sock(&smc->sk) inside smc_conn_free()
inverts lock ordering with smc_client_lgr_pending and
smc_server_lgr_pending on handshake abort paths and opens a mid-teardown
window after conn->freed is set.

1. Deadlock in smc_conn_free()
------------------------------
In net/smc/smc_core.c:1277, smc_conn_free() calls
cancel_work_sync(&conn->abort_work) at lines 1301-1302 for SMC-R
connections when current_work() != &conn->abort_work:

  Path A (socket close / abort / lgr termination holding lock_sock):
    smc_release()                (net/smc/af_smc.c:322)
    or smc_close_active_abort()  (net/smc/smc_close.c:159, 171)
    or smc_close_passive_work()  (net/smc/smc_close.c:454)
    or smc_conn_abort()          (net/smc/af_smc.c:1020)
      -> lock_sock(&smc->sk) held by caller
      -> smc_conn_free(conn)     (net/smc/smc_core.c:1277)
        -> cancel_work_sync(&conn->abort_work) (smc_core.c:1302)

  Path B (abort_work on smc_close_wq):
    smc_conn_abort_work()        (net/smc/smc_core.c:1783)
      -> lock_sock(&smc->sk)     (net/smc/smc_core.c:1790)
      -> smc_conn_kill(conn, true) (net/smc/smc_core.c:1791)

If smc_conn_abort_work() is running on smc_close_wq and waiting on
lock_sock(&smc->sk) while Path A holds lock_sock(&smc->sk) and enters
cancel_work_sync(&conn->abort_work), both deadlock.

2. Why releasing lock_sock() inside smc_conn_free() is unsafe
-------------------------------------------------------------
1) Handshake abort callers invoke smc_conn_abort() -> smc_conn_free()
   while holding both lock_sock(&smc->sk) and a pending lgr mutex:
   - smc_connect_rdma() holds smc_client_lgr_pending across
     connect_abort -> smc_conn_abort() (net/smc/af_smc.c:1376-1394).
   - smc_listen_work() holds smc_server_lgr_pending (net/smc/af_smc.c:2527)
     across smc_listen_rdma_init() -> smc_conn_abort() (af_smc.c:2094),
     smc_find_rdma_v2_device_serv() -> smc_conn_abort() (af_smc.c:2345),
     and out_unlock -> smc_listen_decline() -> smc_conn_abort()
     (af_smc.c:1985).
   Since both functions acquire lock_sock(&smc->sk) before
   smc_client_lgr_pending / smc_server_lgr_pending, dropping and
   re-acquiring lock_sock(&smc->sk) inside smc_conn_free() inverts the
   lock order (smc_{client,server}_lgr_pending -> lock_sock).
   (Note that smc_connect_ism() at af_smc.c:1496 also calls
   smc_conn_abort() under smc_server_lgr_pending, though SMC-D skips
   abort_work.)
2) Dropping lock_sock(&smc->sk) inside smc_conn_free() after setting
   conn->freed = 1 (smc_core.c:1287) but before smc_buf_unuse() and
   smc_lgr_unregister_conn() (smc_core.c:1308-1309) allows another
   socket-lock holder to observe a partially torn-down connection still
   linked in lgr->conns_all with buffers still marked used.

3. Possible fix directions
--------------------------
1) Avoid synchronous cancel_work_sync(&conn->abort_work) under
   lock_sock(&smc->sk) by cancelling asynchronously with
   cancel_work(&conn->abort_work) (dropping the work item's sk ref if
   cancelled), and ensuring smc_conn_abort_work() safely becomes a
   no-op when conn->freed is already set (note conn->lgr ref and sk ref
   lifetime must still keep conn/smc valid until smc_conn_abort_work()
   returns, e.g., before smc_sock destruction or handshake retry).
2) Or cancel conn->abort_work outside lock_sock(&smc->sk) and outside
   smc_{client,server}_lgr_pending at callers, similar to
   smc_close_cancel_work() (net/smc/smc_close.c:114).

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred fix would be
appreciated.

Thanks.

