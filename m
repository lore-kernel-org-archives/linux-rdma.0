Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883376;
	b=NcPvsT8snfsBlLo0NpYeS9jHmN+T5JBZcT+KMsWos7WuggbK/YWgDkxzp02sDXQU+G24
	 151eFdMeJ9xi+iiEfdKah0MYpYjZ3nzFS1ff/0W1S4xJIXFEeMiu6QM4mKxGIzU8AtRSG
	 yoibOZk2PlvB5Qp+rRHwPxPBqKm9JXDLONv1pDFJCPzXUxg78CyDBtv35zJ/PCnMV9kkc
	 Tgl5fyo8JHJ+NTadb7olTtfzTUSJAvtvO/3Zf9jHdhcDqrZl0k2yFGJ/FE4zQQyhxDGTy
	 j0E0fe0twJ28BEVjYKv8Dphxr8XTIB95h7gWbE7INNoIndXBeVtt+4SFfkIVl47ZgDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=koHryg3pEp1dqvf0bckPaBoDShsLzAhipUrT9rWnvgQ=;
	b=Yrw+v/3mE+aTRvRJs8qOBROfDklPmdTf3CZuwRS9nag9W97I5VGLVpyeZyEYk5Iv14wb
	 ky3Rk92+cXsXr4B8nZ/W9JbCIIPfiUovSYjb5DhKnQaoeG40+TzJrAKiGnyj9KY1qh+bk
	 XHCbC2JCbEwYZGpBwCw5170Rg0zkeEDZFkOxMNmqLuain3P6uwarM75uJzo3dPQYlA3bl
	 xYnmC73OW0eEcqdfUptwyONk/EorQLiK35L9ExC/15M2THU+VIvcrDG1966hNY8hC6bbC
	 B3KWS9BYLuZT5e5piZHHiCRXZBIEiLPqiiX+n3dn9spTYJ2fqVVmYfU2Vi3pcpzuUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7qHyokM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D270606A31A;
	Thu, 10 Dec 2026 06:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D270606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7qHyokM
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MJHHO2219680;
	Thu, 10 Dec 2026 06:16:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=koHryg
	3pEp1dqvf0bckPaBoDShsLzAhipUrT9rWnvgQ=; b=g7qHyokMoR3rkQ/x9oCpCG
	97611wtIAbDXoH9vsWvnaaiu3cK/YQh+G4PKoM25tTIRMub16k3MrG/qJSHb/7aM
	NI4OzYH0sTSUVrhDnkUstAXyPPxOCfmDZFF2u1w4M233+DiTA7WcwhMTacUhJqye
	94l9tMkmCjkj2suTbHjf/1bq3DzRXl2KMv+SXslvpOqePCoLcDXp3B/WHHk5e4cu
	UKHpbzCP6X37DqOevlH7JO9vox9miyNFPK58i82baPmzYbM31HhsrzhipPvxwGLj
	VxNS+bW4ezcpLlK/JamF7TDfM27D4tN0X5818c5rr9f6DXuyNE3cQTc2l3zeXLMQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7vq8e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:16:02 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA20erP1803881;
	Thu, 10 Dec 2026 06:16:01 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6r2ds-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:16:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6Fwe524707778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:15:59 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D415A58058;
	Thu, 10 Dec 2026 06:15:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 105AA58063;
	Thu, 10 Dec 2026 06:15:52 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:15:51 +0000 (GMT)
Message-ID: <05a8721d-6cc5-49b8-ae25-1aec1e01a7da@linux.ibm.com>
Date: Thu, 10 Dec 2026 11:45:50 +0530
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4 0/8] net/smc: fix the failover cursor switch and
 wrap rollover
To: hexlabsecurity@proton.me, "D. Wythe" <alibuda@linux.alibaba.com>,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>,
        Willem de Bruijn <willemb@google.com>,
        Mahanta Jambigi <mjambigi@linux.ibm.com>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>,
        netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>,
        Wen Gu <guwen@linux.alibaba.com>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org,
        Wenjia Zhang <wenjia@linux.ibm.com>,
        Hidayath Khan <hidayath@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX8/5UDAlGo0vK
 deSmDJHPIjAotOsp3x09YXXIlPb27D+M5LUMX9e2t50VphTQn0gn9Ua6ZmDCU9EpB/cvWGi45Dv
 pNr7zMtJuRs2KD/mXzp/iFgB4ZxXlfSIO+r1hg9PysRmrEv4QxGNoqY8KpsQUtCF9nKLUdjku8d
 m7IsD2b6AFWZdBy9K4o/khiWluxxhbF+btUQb6R0IXXwlS+xg7lwPPRf69xjyiVR901/DtSrhY3
 dxtaAsAvq44KOFtiHXMXkTXL/47A5m+AgBwsD/rs98zaKhg5AiKCFyAFw1fvAtdyNky1hgcuiQ9
 UOFrapBQ05qSvXbqs3cbzf1NgdFGMUwMKbD2U21eJBya03YCiNUYQhdlE5yJZ+Me8N9yc6Ogd9O
 XlsuOlGtKZtnVv3RJlb4PjD8krg2FDqAyh0y9/TuzivbgTIliAWdiPA1l1ueJ7QLGCiK2zaqGiO
 wrWtCwp/ja5kw9L5fNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX+hGCfoAEaIeS
 lvaqta72fLaM7Bes3j3WiQFps76JoSnZk3x/hhCDiOZ9ZwKriQ4VI6Tc1orHw0sQpChIfErtJpI
 sP8eXpiYSx1zWWrlenGBWjdyYp9l0Pc=
X-Proofpoint-GUID: 2Cn0s3KnrWn953FnM65OtSQTnNljUY0G
X-Proofpoint-ORIG-GUID: QpiUqiwOCibsD3ibu2yG7FJTgGfuvWh4
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1a43a2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Bmj8AAmsythLX2CY8EAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100023



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
> smc_switch_cursor() runs at SMC-R link failover under send_lock only,
> while smc_cdc_tx_handler() and the CDC receive handler update the same
> cursors under the socket spinlock. The switch's catch-up orders the
> peer's consumer cursor against local_tx_ctrl_fin with smc_curs_comp(),
> which misorders two cursors across the u16 wrap rollover. A successful
> old-link completion still credits bytes that are being resent if it is
> handled after the switch. The urgent mark has the same rollover problem,
> in recv() and in SIOCATMARK. recv() also tests and sets the urgent state
> under the socket lock only, while the CDC receive handler sets it under
> the socket spinlock. recv(MSG_OOB) does not skip an urgent byte that is
> the next unread byte, and the sender then stalls. A connection in
> SMC_APPCLOSEWAIT1, where data can still be sent, is moved to the new
> link without a resend and without a failover validation message.
> 
> 1/8 takes the socket spinlock around the switch. 2/8 tags each CDC pend
> with a switch generation. It credits a completion only if the completion
> is from the current generation and its cursor is not behind tx_curs_fin;
> both checks rely on 1/8's lock. 3/8 makes the switch work on copies of
> the cursors and store each one once. 4/8 computes the catch-up from the
> signed cursor distance, bounds it by tx_curs_prep and advances the RMB
> cursors across wraps. 5/8 uses the signed distance for the urgent mark,
> in SIOCATMARK too, and makes SIOCATMARK test the urgent state. 6/8 takes
> the socket spinlock around the reader's two test-and-set sequences on
> the urgent state and around SIOCATMARK. 7/8 lets recv(MSG_OOB) skip the
> urgent byte when it is the next unread byte. 8/8 switches a connection
> in SMC_APPCLOSEWAIT1 like one in SMC_ACTIVE. From 2/8 to 7/8, each patch
> needs the ones before it; 8/8 needs 2/8.
> 
> For SMC_APPCLOSEWAIT1, 8/8 answers Sidraya's question on v2 [2]. The
> AI review of v3 [3] showed what goes wrong in that state with 2/8 alone:
> a late old-link completion is credited once tx_curs_fin is more than
> 32768 wraps ahead of its cursor. As with SMC_ACTIVE, the switch can now
> wait for a free slot after it drops conns_lock, and fails if none is
> free in time. While the link group is listed, a close() that meanwhile
> frees the connection waits in smcr_buf_unuse(). It waits there for the
> LLC flow that the switch runs in, if any, and for llc_conf_mutex. Every
> caller of smc_switch_conns() holds llc_conf_mutex.
> 
> Tested like v3 [4], on the same v7.4-rc5 KASAN kernel: x86 KVM guest,
> net/smc from the base below built as a module, soft-RoCE on veth
> between two network namespaces. No KASAN report or WARN in any run
> below with v4.
> 
> New in v4:
> 
> - 8/8, data in flight: the server in SMC_APPCLOSEWAIT1 (the client
>   has called shutdown(SHUT_WR) and keeps reading), 8192 bytes of its
>   writes flushed with an error on the failing link, then the rest of
>   its stream. On net, with v3 and with v4 without 8/8, the stream the
>   client reads breaks at the first flushed byte. With v4 it arrives
>   intact and a validation message is sent. With both sides in
>   SMC_ACTIVE, it arrives intact on v3 and v4.
> - 8/8, the case in [3]: the same state with a 16 KiB send buffer and
>   RMB, one old-link completion held at the failover, then 32770 send
>   buffers' worth of data sent and read on the new link, then the held
>   completion handed back with success, then one send() of as many bytes
>   as sndbuf_space says. On net, with v3 and with v4 without 8/8, the
>   completion is credited, sndbuf_space reads 32768, and that send()
>   copies past the end of the send buffer: with vmalloc'ed buffers, the
>   copy stops at the guard page and the send() continues. With v4
>   nothing is credited and the stream arrives intact. With 32768 in place
>   of 32770, v3 and v4 credit nothing, while net does.
> - 8/8, the whole send buffer in flight on the failing link, its
>   completions held and handed back with success: the stream completes
>   on v3, on v4 and on v4 without 8/8.
> - 8/8, close() during the switch: the server in SMC_APPCLOSEWAIT1 after
>   the client's close(), the switch held for 2 s right after it drops
>   conns_lock, and the server's close() called during the hold. The
>   close() returns only after the hold ends, the switch moves the
>   connection before it is freed, and each link's conn_cnt matches its
>   connections. With a test build whose smc_conn_free() skips
>   smc_buf_unuse(), the connection is freed first and the switch then
>   counts it on the new link.
> - 3/8: two failovers, the first one's resend held, the peer reading in
>   between, a pause right after the credit to sndbuf_space in
>   smc_switch_cursor() and a send() during it. With v3's order,
>   tx_curs_prep gets 69536 bytes ahead of tx_curs_sent with a 64 KiB send
>   buffer; with v4's, 65536 at most.
> - 4/8: local_tx_ctrl_fin.count set to 2^32 - 4096 just before the
>   switch, with a 128 KiB peer RMB and the peer's consumer cursor 8192
>   bytes past it. With v3, the wrap after the switch is wrong; with v4,
>   it matches the 64-bit result.
> - 6/8, SIOCATMARK: the reader on the last byte of wrap 65535 with no
>   urgent data so far, a pause between SIOCATMARK's copy of urg_curs and
>   its test of urg_state, and the peer's urgent byte, 100 bytes further
>   on, received during the pause. v3, and v4 without the new lock,
>   return 1; v4 returns 0 because the receive handler waits for the
>   lock. With no urgent byte sent, all three return 0.
> - 6/8, two stress tests with 20000 urgent bytes, each after 32 bytes of
>   data: in one, a thread calls SIOCATMARK in a loop while another reads;
>   in the other, the reader runs alone, one byte per recv(). No
>   SIOCATMARK call fails. With the reader alone, the data arrives in
>   order, without the urgent bytes. With the SIOCATMARK thread, the data
>   arrives the same way when the reader waits in poll(). That reader ran
>   only on the KCSAN build below. With the SIOCATMARK thread and a reader
>   that waits in recv(), both runs stalled on the lone urgent byte
>   described under "Not fixed here".
> 
> Run again with v4: 40 tests from v2 and v3, with the same results as
> v3 had (as v2 had, for the tests without a v3 result).
> 
> On a PROVE_LOCKING build of the same kernel, there is no lockdep report
> with v4 in these tests: the failover test, the SMC_APPCLOSEWAIT1 tests
> with data in flight and with a held completion, the SIOCATMARK pause
> test, the SIOCATMARK test with a skip pending, 6/8's test with a second
> urgent byte arriving during recv(MSG_OOB), and 8/8's close() test.
> Without the BH disable in SIOCATMARK, lockdep reports an inconsistent
> lock state.
> 
> On a KCSAN build of the same kernel, with a reader that waits in poll()
> instead of in recv(), 6/8's two stress tests give no KCSAN report on
> urg_state with v4. Without 6/8's READ_ONCE() and WRITE_ONCE(), both do.
> 
> The series is on net and does not depend on the CDC cursor bounds
> series [1], which is marked "changes requested". 1/8, 2/8 and
> 5/8 to 8/8 apply on top of [1] as they are. 3/8 and 4/8 rewrite the
> block of smc_switch_cursor() that [1] 6/6 changes. They replace that
> change and keep its bound, tx_curs_prep.
> 
> Not fixed here:
> 
> - A peer whose consumer cursor is past tx_curs_prep, IOW past every
>   byte queued for it. The catch-up stops at tx_curs_prep and leaves the
>   producer cursor behind the consumer cursor, so peer_rmbe_space is
>   wrong. The peer's reader then gets wrong data, as on net. See v3 [4].
> - A conforming peer that keeps reading between the switch and the
>   resend. Its consumer cursor passes the rewound producer cursor, as on
>   net. If it crosses the end of the RMB, the resend's write ends past
>   the RMB and is refused, and the link group is terminated ([1] 5/6
>   keeps that write inside the RMB).
> - The other closing states: SMC_PEERCLOSEWAIT1/2, SMC_APPCLOSEWAIT2,
>   SMC_APPFINCLOSEWAIT and SMC_PEERFINCLOSEWAIT. smc_sendmsg() takes no
>   data there, but the close waits only until the last writes are posted,
>   so they and the close CDC can still be in flight when the link fails.
>   They are not sent again. Tested with the server's last 8192 bytes and
>   its shutdown(SHUT_WR) flushed on the failing link, in
>   SMC_PEERCLOSEWAIT1, SMC_PEERCLOSEWAIT2 and SMC_APPCLOSEWAIT2: on net,
>   with v3 and with v4, the client gets the bytes before them and then
>   times out without EOF. The same test without a failover ends with all
>   bytes and EOF.
> - SIOCATMARK once the reader has read up to the urgent byte: 0 on net
>   and with the series, 1 on TCP. See v3 [4].
> - SO_OOBINLINE switched on between recv(MSG_OOB) and the read that
>   reaches the urgent byte: the byte is never skipped and the sender's
>   next send() times out, on net and with the series.
> - A reader can sleep through a lone urgent byte: smc_rx_recvmsg()
>   skips an urgent byte with no data after it only before the wait, and
>   the wait does not count a valid mark. A byte wakes nobody if it
>   arrives between the skip and the wait; the byte is not skipped and
>   both sides wait until their timeouts. Seen in some runs of the stress
>   tests above, on net and with the series; other runs complete.
> 
> Test patch and logs on request.
> 
> v4:
>  - 8/8: new [2], [3].
>  - 2/8: the comments above smc_curs_sdiff() and in smc_cdc_tx_handler()
>    reworded.
>  - 3/8: the credit to sndbuf_space comes after the stores of
>    tx_curs_sent and local_tx_ctrl.prod [3].
>  - 4/8: smc_curs_advance() adds in 64 bits [3].
>  - 5/8: the stable note names the two patches it needs; one sentence
>    about SIOCATMARK made exact.
>  - 6/8: SIOCATMARK reads the mark and its state under the socket
>    spinlock [3]. READ_ONCE() for the reads of urg_state outside the
>    spinlock, WRITE_ONCE() for the writes they can race with [3].
>  - Commit messages of 2/8, 4/8, 5/8 and 6/8 reworded.
>  - Reviewed-by dropped from 3/8, 4/8 and 6/8, whose code changed; kept
>    on 1/8. Reported-by lines for the AI review dropped; its Closes:
>    links stay.
>  - On net c1c39137dcc3, like v3.
> v3: https://lore.kernel.org/all/20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me/
> v2: https://lore.kernel.org/all/20261128-b4-disp-360e65c5-v2-0-d9c05004d430@proton.me/
> v1: https://lore.kernel.org/all/20261113-b4-disp-1a9ab9b0-v1-0-4a7c8d85d849@proton.me/
> 
> [1] https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me/
> [2] https://lore.kernel.org/all/9814c137-6b38-40c0-839b-107877f4ef66@linux.ibm.com/
> [3] https://lore.kernel.org/all/sashiko-outbox-249480@kernel.org/
> [4] https://lore.kernel.org/all/20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me/
> 
> ---
> Bryam Vargas (8):
>       net/smc: take the socket spinlock across the failover cursor switch
>       net/smc: do not credit stale CDC completions after a link switch
>       net/smc: store each cursor once in smc_switch_cursor()
>       net/smc: fix the failover catch-up across the cursor wrap rollover
>       net/smc: order the urgent mark across the cursor wrap rollover
>       net/smc: update the urgent state under the socket spinlock
>       net/smc: skip the urgent byte when it is the next unread byte
>       net/smc: switch the cursors of a connection in SMC_APPCLOSEWAIT1
> 
>  net/smc/af_smc.c   |  16 +++++--
>  net/smc/smc.h      |   3 ++
>  net/smc/smc_cdc.c  |  15 +++++--
>  net/smc/smc_cdc.h  |  30 +++++++++----
>  net/smc/smc_core.c |  70 +++++++++++++++++++----------
>  net/smc/smc_rx.c   | 126 ++++++++++++++++++++++++++++++++---------------------
>  6 files changed, 172 insertions(+), 88 deletions(-)
> ---
> base-commit: c1c39137dcc3134010566ff29a81c93124efa539
> change-id: 20261206-b4-disp-7aa83bc6-2a301bf2d735
> 
> Best regards,
> --  
> Bryam Vargas <hexlabsecurity@proton.me>
> 
> 

Please address AI review comments on 7/8 and 8/8.
