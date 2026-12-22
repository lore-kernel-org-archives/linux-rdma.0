Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917444;
	b=R2KIU80oaJ7sYIOUmNUD0BJuOWQwWhu2CJEX36qE1VprHH9qwGMR44u66CoqYsxYEWS2
	 3aoa8K8l90k7KCkdGiCqTkHWGXU3mLiRTCnJVRWxIPSO8WqkF8s4C6/0HdGYswLK4HzWV
	 6tvbSPcI/lq4whv1srOmLy0QSOctSvZfHY/NtFHpEzVfikK0l4qzWqfIASfLphJLoE6nY
	 vS5MCsSMaBEVV3Z1PIFdFVTtPf1HCuzrpPDQHeYw6PdXKvJ2QHxPi5oYECCzFatXjIQFC
	 oDOrN4javdJiIhrb0WVx2w+TaOzAwRJkyjtl0kPiM4sKhDpjudwn+eQkuq7dh8WkBpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H4UGWKxUlURPzr5s/tJAliLYieqkAbK30RX4dr7lA1I=;
	b=J1Tk4V2lGx1o8qlMJtPH4lTxgMUW+ca1pXWUFiLKE0iG+iCSOSd8egelfr4oV4JDiZf/
	 eWO5B9mJCPC+7ansEbbGwHwLOywn21IOx1J2V8xdsd3+gUrd4e/ck7rL6RRxI+zj/jqHN
	 i7+YNbWoS6gzikdULfuTmUk/CO/uxKgmObGgniA9R55sZ9M+eFJwR5oOla47ZXe0TQkHZ
	 MVryKb1kV2rZHCUMwNv/MuV7qc7Y26X/MmocUxmXK4D+zEUzaxJMl+jD1yQsLDiTDZ7ao
	 0xgC3SaxbTYAFmBBtzKH9eABCakyOplcV8ZK9SVZBgwINrShzqq+pWY6NHg0kn9ZIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qbE2ERVU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38C2606A31A;
	Tue, 22 Dec 2026 05:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qbE2ERVU
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UBHD2101282;
	Tue, 22 Dec 2026 05:30:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=H4UGWKxUlURPzr5s/
	tJAliLYieqkAbK30RX4dr7lA1I=; b=qbE2ERVUgZz5PHT4yEKXFebOkajAVBfu1
	TG7c83LmjxbUlNxsVrflnth/Uphba9JkuCz/pIlvG7+l5b9HgqZSCms3bWAvqSgP
	yPOuMFWTYa/67gsfWoUjsUUcyK51UG4htfWByUvFC4lMXpOWJxcKO717KBqQtQP/
	RDX2lC4mfITyflIMozEqKM+AaDZ52a+fzBaocdO/KosLCV5YxFMAcyKgegeMoQCt
	fkyK3H1YSRaP3ahsjn2/tzFXQZ8GXE6/MyDwpeuBKE79l0gnjcieSYmCT2ynb6Tf
	+fOKFF/c+OLBEp8ygBJiNloI6xk+NTxbB0hPLyKKebijcdY6CaMmQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm4p4s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 05:30:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nWNJ3462717;
	Tue, 22 Dec 2026 05:30:40 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvfn0d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 05:30:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM5Udcb34603684
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 05:30:39 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E12E05803F;
	Tue, 22 Dec 2026 05:30:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A74E258056;
	Tue, 22 Dec 2026 05:30:35 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 05:30:35 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>, hidayath@linux.ibm.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: Re: [PATCH 0/2] net/smc: fix smcd_dev_list.mutex deadlock and report abort_work deadlock
Date: Tue, 22 Dec 2026 11:00:33 +0530
Message-ID: <20261222053033.43989-1-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179786034284.243262.2688210120634045599@whu.edu.cn>
References: <179786034284.243262.2688210120634045599@whu.edu.cn>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNSBTYWx0ZWRfXxOaprvmUDr0s
 hs72+Tj19qpbDeh4fItH2ppja12Txskm9Pz7w1Dve76y7SBofLK25Wyc1yxN6hfJR79iYHiMMG3
 Fv6ehtOMynmM8rAMAigqepKhkBOlSItwMB7LBuMnor3jHeYoDM6A+np31Nf4zelXhxQLW3zfxGP
 oOMaHVcwWLuZvg+fPkCyLVivEz9I55b9b7XHONFkfcPESk43jr7lQk25BlcVBCZnyQg8s1tVHS/
 u/WRW+uRybQX6Qd433+WUSJz/eGMY5HWxZc3i1pRl/eCp/OA/xULm0o75NNIygvhianFhd2khpo
 y/+mzthMJysWrJaYtscFvT6eWziCQpOCJA9RVotxwgzXRaIkphs83LRReR7cwirRT4qLhBZ0S7L
 5qU3d2HrggUhB2ogNtRPOshLXHDM61IzUwpHgvNR312OW1arT7GCiL376b+rpl2EJQ4jMfVYvp2
 0JF4A6FKwO/EaLrVWgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNSBTYWx0ZWRfX3aDFrECs+a0P
 Ne23zON2wnYKntc6G8x4ZYz3lfHIfgJoUbJqFi9jGDqEFLAkKop60K1sDck8YVg224y1WYojTl9
 yC0TK3/7M9r6+/SiSkt1dx1lkmxY9SA=
X-Proofpoint-GUID: UzLISaYOPlYmVysACHJOTXUlYRDdKVWO
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a0b01 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=gMpYsTeBeRlLV07DBYwA:9
X-Proofpoint-ORIG-GUID: LtAj34GOV5QkNpR5Zj7lSdULk-ZOAo2D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220015

> smc_lgrs_shutdown() holds smcd_dev_list.mutex while calling
> smc_smcd_terminate_all(smcd) -> __smc_lgr_terminate() -> smc_conn_kill()
> -> smc_close_active_abort() -> smc_clcsock_release(), which calls
> cancel_work_sync(&smc->smc_listen_work). Meanwhile, smc_listen_work()
> calls smc_listen_find_device() -> smc_pnet_find_ism_by_pnetid() (or
> smc_find_ism_v2_device_serv()) and acquires smcd_dev_list.mutex. If
> smc_listen_work() is running and waiting on smcd_dev_list.mutex while
> smc_lgrs_shutdown() waits for it inside cancel_work_sync(), both
> deadlock.

I don't think the two ends can meet. The conn is registered in the lgr only
after the device lookup: smc_find_ism_v2_device_serv() takes the mutex for
matching, drops it ("separate - outside the smcd_dev_list.lock"), and then
calls smc_listen_ism_init() -> smc_conn_create(). The v1 path is the same:
smc_find_ism_device() takes the mutex, smc_listen_ism_init() runs after it.
While the listen work waits on smcd_dev_list.mutex its conn is not in
lgr->conns_all, so __smc_lgr_terminate() never waits for that work.

The cancel_work_sync() leg is also unreachable for a handshaking child: it
stays SMC_INIT until smc_listen_out_connected(), and
smc_close_active_abort() does nothing for SMC_INIT, so smc_clcsock_release()
(and the cancel) only runs for sockets in the active/close-wait states,
where the listen work has long finished.

What terminate can do is wait in lock_sock() for a registered child that is
sitting in smc_clc_wait_msg() for up to CLC_WAIT_TIME while the dev-list
mutex is held. That stalls other listen work and new connects, but it
completes. If you have a trace with the listen work blocked on
smcd_dev_list.mutex while its conn is already in an lgr, please send it; it
would change the picture.

> Collect all SMCD link groups into a local list under smcd_dev_list.mutex
> and smcd->lgr_lock (mirroring smc_smcr_terminate_all()), release
> smcd_dev_list.mutex, and then call __smc_lgr_terminate() outside the
> mutex. Active link groups keep smcd->lgr_cnt non-zero so concurrent
> smcd_unregister_dev() still waits on smcd->lgrs_deleted before freeing
> smcd.

Two problems with the implementation as sent:

- __smc_lgr_terminate() lost its soft argument in 5ddb3125d457 ("net/smc:
  kill the SMC-D receive tasklet when terminating a link group"), which is
  in net-next. __smc_lgr_terminate(lgr, false) does not compile there.

- The patch drops the lgrs_deleted wait that smc_smcd_terminate_all()
  performs. smc_lgrs_shutdown() depends on it: an lgr that is already
  terminating makes __smc_lgr_terminate() return early and it is freed
  asynchronously, so shutdown can return with lgrs still alive.

If the goal is only to keep smcd_dev_list.mutex out of the termination,
collect the devices under the mutex (with a reference) and call
smc_smcd_terminate_all() after dropping it, rather than inlining half of
that function and losing its wait.

> I noticed an AB-BA deadlock between smc_conn_free() and
> smc_conn_abort_work() on the socket lock (&smc->sk).

This one is real, and we are already tracking it. Hidayath Khan has a v3,
"net/smc: fix abort_work termination in smc_conn_free()", that cancels with
non-blocking cancel_work(), checks conn->freed in the work handler and moves
INIT_WORK() to smc_sk_init():
https://lore.kernel.org/netdev/20261006073550.1595003-1-hidayath@linux.ibm.com/
It is changes-requested in patchwork.

> I am sending this part as a bug report rather than a patch because
> temporarily releasing lock_sock(&smc->sk) inside smc_conn_free() inverts
> lock ordering with smc_client_lgr_pending and smc_server_lgr_pending on
> handshake abort paths and opens a mid-teardown window after conn->freed
> is set.

That reasoning matches that thread. Please post this analysis there as a
reply; it is useful input for the v3 rework. The asynchronous-cancel
direction also runs into the lifetime problems you list, since the work
still takes lock_sock() and touches conn.

Thanks,
Mahanta
