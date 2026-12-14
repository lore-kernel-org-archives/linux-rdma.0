Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234740;
	b=qSQT0ciYr2YL72naeh8tM9OmvW43zOpIyVYEa+PkxVLiEAvQzD9Bzy284sSIU9Js6qpQ
	 6lr017QDtVgHaAvbPIoLcvGlkuvuyWPoaHju8bISsaXb6pbRoOagVUqPRj2R4FMhWzcLU
	 HnybrhvOpMVC0uY+nw8WSLhqw7io+FxRimQD41EEtH1WNsEqtlMhv0SjZYQIa2UPyxUXX
	 OLiTD2Et1JMjhaOIA4F+w+6P+rJsIPhYWACKBJchYYIUAtmAZu5aYlfhgwIrQFXO6daM4
	 XfdLVAN49mCi9MZYikGiLPeDrfWllU9u+sIaScU8ILWcMovfTIF/J2bHsi5ktv2vFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O5+xNlZ1xTo6Bq9wdv2oa83XQZEWYoR4AsDkgVf1Csw=;
	b=SmSfSxf+GcWvScGTVtovkQ7LkQOhKlgba/xILzFVeLBTQqtpBYQZ7IMdUr+/ywKc3i8Y
	 ERnucKEmYCmJ/Hm+aJHGDCKvQqVyO7Nt6HzCp9XGXgfkiztZETZRlVgsy1a4G6oyt1DVU
	 tcoMAwt2IJFbaFSSO19LY49nt9BziYyMh15CMOtKcJrmdI2SVbrUdDBClC3Uq0k08BNSK
	 lXyidY1MieSgM9C3lk1I+IeDn2skpkjwGy1Epikt49oeFrri+FwrbytTwhfp+rOBFM0Gn
	 RvyBbFycvs2dgQ0RUn86ouoXT0ZI3q9Md0JO/hVPf0KaEFGTJgGOoqXcSII1oVMtjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oGPyca8x;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA2A606A32E;
	Mon, 14 Dec 2026 07:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA2A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oGPyca8x
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UmnP905183;
	Mon, 14 Dec 2026 07:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=O5+xNl
	Z1xTo6Bq9wdv2oa83XQZEWYoR4AsDkgVf1Csw=; b=oGPyca8xFUSq6CjV9pxii6
	zmGZOGylxThb6kzum5I6cqTtNx9g/umibmHFRQziVwz0rTLR/j8ITZqoSb54qpgx
	0R+xYkzVNvtsKBLROYF85qhH/tm+xuz3EH+ZcZAEonEiW2iIfy+0dcnmQgdh2QhD
	322jJmtAQWCKTnzyn56LgpCCR90VXthe3hHD/bAUNteMEmAjNA+KNurxlYAJAB6G
	FsBsr3ITvHTE0P+VMKxxhwaANJxlrhU+b1aYng5pYbyKvspDztnFV3QcjMv6JmGJ
	0G/gxGDMQOd64k2hp5p//SsLkgHUfdVZNrQK5M5nXkAzJB8jyG22/wBSyYdHo1KQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb7r57-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 07:52:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YH46451745;
	Mon, 14 Dec 2026 07:52:18 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpm5kj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 07:52:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE7qGb362783940
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 07:52:16 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A3D25805D;
	Mon, 14 Dec 2026 07:52:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A13905805A;
	Mon, 14 Dec 2026 07:52:13 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 07:52:13 +0000 (GMT)
Message-ID: <4564e16b-c4a2-4f55-a337-188e445a76e3@linux.ibm.com>
Date: Mon, 14 Dec 2026 13:22:12 +0530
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
Subject: Re: [PATCH net] net/smc: kill the SMC-D receive tasklet when
 terminating a link group
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261211123156.43047-2-mjambigi@linux.ibm.com>
 <sashiko-outbox-265537@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <sashiko-outbox-265537@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: f3_mAAKBN1N6fasXXXDMrCxx0_0fH304
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1fa033 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ksHV0PUPtE9sE6q5wHAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfXyATOM85O7bfl
 CBMLWYQbAMzc9yv1q1pQVNn8pH25AY2fjHNRPzmZC8AVGrNulbPPbLuoB2ZwrY7GaKHgwgznCGI
 zHF5Gn8SiDYk3/Khqe5ymuh3az/HAz3AkV/w00Y7Jkh/4raSw6KNQZqZAEzNuyuua74BhKmY4/E
 tzsczIIgzLQvtDcljBPWhl5W+ZWvVad8cLCCAZDRLTDO8wHDWQv5pZzaVPp9jeLk6KtCRQOBAe9
 XxHy4WtmIZT4zFb6KMcaNx7pURfjTHb8iPCzBSOIPZMMCDxrRFdsOOhhuG9S063GqDjYKqmRGZP
 wXlN5twQRzTdpk6WManX5Z08/csz2Qo6MC8bPPwlsCWsPN/f2ghZixc+9//GJiLvBMM40Js/sEu
 BGivALM0lvXiYZeERH1oXMsgwVwr6wITykERxhj3xj5jxYCbXfCFZch9pcqu6kVpeXAZoFfndHB
 NdOfx16qF3e88Xcsx5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfX2vCUhY+anb8I
 CDgD6Po/qL0E+D+5Z0ZLc21DysOqTyjRPbaeNHRaA1W/oiD5gA/59KnblcU80qfyt2yruHg0RQq
 c9Tr9+4St5fFkWE8Da8OG/Md4LXgRMI=
X-Proofpoint-GUID: f3_mAAKBN1N6fasXXXDMrCxx0_0fH304
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140029



On 12/12/26 6:02 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net/smc: Fixes trailer cites 61f434b0280e instead of
>   5421ec281df9
> --
> 
> commit fc27867e53c6e95aa1e0b205c02ebdf85e117c27
> Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
>> net/smc: kill the SMC-D receive tasklet when terminating a link group
>>
>> smc_conn_kill() waits for the SMC-D receive tasklet with
>> tasklet_unlock_wait() when a link group is terminated immediately, for
>> example when an ISM device is removed. That only waits for a running
>> tasklet and leaves a scheduled one pending. The connection is then
>> unregistered, which clears alert_token_local, so the later
>> smc_conn_free() on socket release skips tasklet_kill(). If the pending
>> tasklet runs after the socket has been released, it reads conn->killed
>> from freed memory.
>>
>> Use tasklet_kill() for the immediate termination as well. It runs in
>> process context under the socket lock, and a tasklet that has not
>> started yet returns immediately because conn->killed is already set. The
>> soft flag selected only between the two tasklet calls, so drop it.
>>
>> Found by manual code inspection, not from a reported crash. The race was
>> not reproduced at runtime and no selftest covers it.
>>
>> Fixes: 61f434b0280e ("net/smc: Resolve the race between link group access and termination")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
> [Severity: Low]
> Should the Fixes: tag point to 5421ec281df9 ("net/smc: abnormal termination
> of SMCD link groups") instead?

Agreed. 5421ec281df9 is the right tag: it replaced the unconditional
tasklet_kill() in smc_conn_kill() with tasklet_unlock_wait() on the
immediate path, and smc_lgr_unregister_conn() already cleared conn->lgr,
so smc_conn_free() returned early and skipped the kill from that commit
on. 61f434b0280e only changed the early-exit predicate to
!conn->alert_token_local and kept the skip.

Fixed in v2, which now cites 5421ec281df9.
