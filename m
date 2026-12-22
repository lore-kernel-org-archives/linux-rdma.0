Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922372;
	b=j1qGtN121Lc0g/hYcUwSGUE91TmNIg1WBP0itx4fQTK1ziKNpvQQi2Z01ju2mcWCKuys
	 gx27ElMJtwCiDg0y74kaeWh7+zGKeaEwm0cAXkSNv7VxOp5AsPqltSMFoc/xCUOTLhZb8
	 r4DChTfAMoZVh5yjiyfdPqmNiYPodduFhT3dXVKm4LfUsFOZQm8jINPgSPwpyBfDI0cae
	 TQ6QEnFDymLKdeTLMgFBp4l5ygfoi6cy+yVcz4K8RkILMZvYF7/PQvHv5QfeQS+IjNmIp
	 A/BcnZE2M3+g4rfiAHseMhkbLEmmX3XrSbBBSnfJ5ia2JNexTWkuGE0vtTq8C/RiMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/7u9RrFkQl5LAl/4eBUN+76rkfOtD2dk8zG6sCYUc78=;
	b=On4lYR24y1QA7Hg13rIFBTFWuGLQleIfIulm4izOwzvmKkghj/DH0rDCWATJJTmwosZx
	 UPwvynAsmKdfpOraAM+2uZPJ5WoumZYuiu311HpF7yTbj2+yfoxYQDu3+Vxgfv6A0IICB
	 OyLdBErl0Aw2l6fSKoosgDoy4gv8p7DSKeLtJV3Aww7o12Pg5HNxjvjaAH0WsUCC7qwka
	 1OExq9qxfDPB+juB8o73j45jP6bybKR9SxNAasA5hu7DMuRiFN8gZ9WLfuuzz7NqR9lUy
	 dg7+rmiMLGwuRbOBLRxoyj2ixBZV3qtb4YQAUUEONmYAxXkYZn003IlrFqn1Hnc5U+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nqL0zBon;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1D2E606A339;
	Tue, 22 Dec 2026 06:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D2E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nqL0zBon
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=/7u9RrFkQl5LAl/4eBUN+
	76rkfOtD2dk8zG6sCYUc78=; b=nqL0zBon1O7GIrzt6iDpRO9DzgMeO5d9cmYDc
	PmjY51vSOAZwmFY+6EwJJuvS6g8cXx0ifF/Cvspt9WSDC2WZmuGOclgiLF4fao3a
	BBJ4MrN/VIUnTg8Ys29IU/Tv+L7Mm0g5eFf3DVLJu55nQRdDKeemmh/Tv42ogkDw
	AdjUdM=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCn3xo+Hipr0WmMAA--.48810S2;
	Tue, 22 Dec 2026 14:52:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S7;
	Tue, 22 Dec 2026 14:52:45 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 hidayath@linux.ibm.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] net/smc: fix smcd_dev_list.mutex deadlock and report
 abort_work deadlock
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231621.288180.9308666290934068214@whu.edu.cn>
In-Reply-To: <20261222053033.43989-1-mjambigi@linux.ibm.com>
References: <179786034284.243262.2688210120634045599@whu.edu.cn>
 <20261222053033.43989-1-mjambigi@linux.ibm.com>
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
X-CM-TRANSID:Bw4BCgCn3xo+Hipr0WmMAA--.48810S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoW7JFW7JFW7Zr47tr1xur43Awb_yoWfAFX_ua
	yqqw129w1DZ3yfuw1Fka1rZrWfJa15tr1fGr4UA3y7Kry8ArsrWr1rCw1fAr18J3yrGrsr
	KrW5ur4qkw129jkaLaAFLSUrUUUU1b8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbaxYjsxI4VWxJwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x07U5b1nUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcJCGspRmUg1AAAsS

Hi Mahanta,

Thank you very much for the detailed review and walkthrough of both parts.

On [PATCH 1/2] (smcd_dev_list.mutex): you are right that the two legs
cannot meet -- smcd_dev_list.mutex is dropped before smc_listen_ism_init()
-> smc_conn_create() registers conn in lgr->conns_all, and
smc_close_active_abort() is a no-op for SMC_INIT sockets, so
cancel_work_sync(&smc->smc_listen_work) is not reachable for a
handshaking child.  Thank you also for pointing out the net-next
__smc_lgr_terminate() signature change (5ddb3125d457) and the missing
lgrs_deleted wait.  Please ignore / drop [PATCH 1/2]; I am withdrawing it.

On [BUG 2/2] (smc_conn_free() vs smc_conn_abort_work()): thank you for
the pointer to Hidayath's v3 thread.  I will post the lock-ordering and
mid-teardown lifetime notes as a reply there so it can help with the v3
rework.

Best regards,
Keqin Zhang

