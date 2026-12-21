Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860365;
	b=LBFeHPYqvq5cf2bzliJwa9OoDaR8tb5Ol9DB2rPr1FSbG0OAJvAyOOh+PjUNmxqI8Tul
	 RRvGEebLnKCxE5yyHhD20hhD0czXEtDbvFNX35prCfA+Bx1ac8CuRZc2EIu0ehjgG8UUB
	 P0/sW6ffIHvlUJNeYXscQJH8bBt080ytOdmUneIydBVwziSHoJiaWsJVdJ1MJsFkl/csY
	 yhuSr5Y6uRRBVkFFvJceQyzgpBwKj55BAa1rq3uC/OEPsr/cx3Cw57VA2P8rqd/FZl97v
	 PaV7urkHlUtE7SyVinPOvXMsUk/quC13uAveugVapaClWXIzyzILB+DotbINLXY5GZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860365;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rbpYsc7s5QcUuC8jL/oHurBrK75gXt/hMd4djgG/9HU=;
	b=e/6Zhn4q4uY6YQexGZ3GrCc9TgOyHy+PaydkAb68inNmwe7uDK0uGWGAMBfW+H0xt37Q
	 3lCi95AZhlDdutrmUZur0mw2AKA0bbW+3cp0/mC8BIjC6mN8VW6N27KgHRJoZSkESgXJm
	 Wjf2dGvdEpSuL+fasQKVKyTcad2CdN6sZnxC+Qs2cmUx+GcXM+xO9eZ8CaMmSy+aHzmLo
	 fqikbPCmeNBYhzAYayytTOI76YytVOBoRpfE1cOGCN28MMGBfjCFj52FruGhbs3hX4e8G
	 /N4FshBBqB5v6claoD8VNT1wUsCQHLTApyR6QhS+hgaEsjzAmJV2TNxIJcbQMG0Z2sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pC5SY6IK;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D21A606A33F;
	Mon, 21 Dec 2026 13:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D21A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pC5SY6IK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=rbpYsc7s5QcUuC8jL/oHu
	rBrK75gXt/hMd4djgG/9HU=; b=pC5SY6IKECtXctfAmoaUszb8dykvMWFN9NddH
	Ct0MT/acMevL5kGKkHXcYru5KBdyetnWUOp16DrUV46eSQ+xJb6PtybHmA28bSuC
	oSwtIb+NllyejZdkVdss4kinHYaXOOTZFMeC1/JBVrLIxOrQ2HnhDqEq6lkghEvO
	gIzU74=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnHRgALClrvkyLAA--.35668S2;
	Mon, 21 Dec 2026 21:39:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnOCj2KylrF5wxAQ--.17078S3;
	Mon, 21 Dec 2026 21:39:10 +0800 (CST)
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
Subject: [PATCH 1/2] net/smc: avoid terminating SMCD link groups under
 smcd_dev_list.mutex
Date: Mon, 21 Dec 2026 21:39:02 +0800
Message-ID: <179786034284.243262.2010768910295935129@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAnHRgALClrvkyLAA--.35668S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxZFWDKw48Kr18Ar1kGFWfZrb_yoW5XF4xpr
	ZxW345CFW8ZF1kZw45GFsruFWrW3W0gw1DW3yYgrn3Gr1rA3yUta4xW3Wa9F9YyFs7Xw13
	tr4rZr1fuw4UA37anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBIb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aV
	CY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUUVc_3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGsn9bQ64AAAsQ

smc_lgrs_shutdown() holds smcd_dev_list.mutex while calling
smc_smcd_terminate_all(smcd) -> __smc_lgr_terminate() ->
smc_conn_kill() -> smc_close_active_abort() -> smc_clcsock_release(),
which calls cancel_work_sync(&smc->smc_listen_work).  Meanwhile,
smc_listen_work() calls smc_listen_find_device() ->
smc_pnet_find_ism_by_pnetid() (or smc_find_ism_v2_device_serv()) and
acquires smcd_dev_list.mutex.  If smc_listen_work() is running and
waiting on smcd_dev_list.mutex while smc_lgrs_shutdown() waits for it
inside cancel_work_sync(), both deadlock.

Collect all SMCD link groups into a local list under smcd_dev_list.mutex
and smcd->lgr_lock (mirroring smc_smcr_terminate_all()), release
smcd_dev_list.mutex, and then call __smc_lgr_terminate() outside the
mutex.  Active link groups keep smcd->lgr_cnt non-zero so concurrent
smcd_unregister_dev() still waits on smcd->lgrs_deleted before freeing
smcd.

Fixes: 82087c033053 ("net/smc: switch smcd_dev_list spinlock to mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 net/smc/smc_core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..4bac237a2dee 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -2793,16 +2793,28 @@ static void smc_core_going_away(void)
 /* Clean up all SMC link groups */
 static void smc_lgrs_shutdown(void)
 {
+	struct smc_link_group *lgr, *lg;
 	struct smcd_dev *smcd;
+	LIST_HEAD(lgr_free_list);
 
 	smc_core_going_away();
 
 	smc_smcr_terminate_all(NULL);
 
 	mutex_lock(&smcd_dev_list.mutex);
-	list_for_each_entry(smcd, &smcd_dev_list.list, list)
-		smc_smcd_terminate_all(smcd);
+	list_for_each_entry(smcd, &smcd_dev_list.list, list) {
+		spin_lock_bh(&smcd->lgr_lock);
+		list_for_each_entry(lgr, &smcd->lgr_list, list)
+			lgr->freeing = 1;
+		list_splice_tail_init(&smcd->lgr_list, &lgr_free_list);
+		spin_unlock_bh(&smcd->lgr_lock);
+	}
 	mutex_unlock(&smcd_dev_list.mutex);
+
+	list_for_each_entry_safe(lgr, lg, &lgr_free_list, list) {
+		list_del_init(&lgr->list);
+		__smc_lgr_terminate(lgr, false);
+	}
 }
 
 static int smc_core_reboot_event(struct notifier_block *this,
-- 
2.43.0

