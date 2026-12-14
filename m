Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240959;
	b=0gosqmZ6XlrnBirQQtwcuny69KtZU9VXHlvX5cWaKE6gsRU9dv/WKAHp01C5Hk5DfA2C
	 +gbJMmtdlaukbc1xLTp/g+uA7vXcL6iXC0caLXK5/mzUgi6IXaiTaKog9Fr7kSPLTzcVg
	 ecgk7Y3coTvHyFGV/kXBQH73DU1wYX10q+UXBJAadvYmJcI/ZREKkXQe/93Nd6riCkZoQ
	 k+qDkf2wgi0LdpIQTc6m9QazSzhsUumiEcR4LwwiL+wcFTBBbLH24CDKz2o76NZLL6pD3
	 kQB5rmXuLL1bfr+wmeHBIk8R/13/4k/HqfHzxbGmBTXZjOFfcfLyW04+/A7n0Ge581A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3oKewrbfwdeE2KT3ghzcSkTEDrFRfhkP3A9Gxnv0SgA=;
	b=DIfKnPTjIuJF1NopXIqrIqdlh4vi6LhfSzw8FFJd5ZL/atBIxHpPHIT2RQ0z8rQU+A5L
	 9SyB3/vCpdq9XjEOw6HywJQLq1kUNo2av+xCr5FVUbd7adqGeZHwYh87sJG3ggrVrAUVY
	 D2dMHoL/M9T/Lmhf1VvVgRMYTr9B/MBaS+8H3e0SsV342LU3qPEyD1D5AQaviZbRdME/z
	 cLJdWRuP1EYk9h30SqwCyzqXrZpKnShcE6I46Zowpt/fPsZiVGWnsCwmvbqZ0tuAXqlWl
	 9p+jksqv1s/pgzpqOqlAkapX3EEWzJcVRnWCXa7iIA7jDvGOtK6FEtat8+MTmWR4kZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="X7WjO8H/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23473606A31D;
	Mon, 14 Dec 2026 09:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23473606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X7WjO8H/
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7Ufxb3426775;
	Mon, 14 Dec 2026 09:35:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3oKewr
	bfwdeE2KT3ghzcSkTEDrFRfhkP3A9Gxnv0SgA=; b=X7WjO8H/WEDagrZhj/Avfg
	N45ceDILecOjvIv4GdhWZx3vQIoEnVmELMaQEhRqgFqMUWlNL6MmcxgMtKT7DhW2
	joZ3mF1e9wz3TXKKmN1Nhxc7emFfQ/Y5GF08aqeKbDNpO2+82ryujwQNrQeDKeZD
	N00qC0+6q+UgREn+sJpTD5PeQ7ch3ne4ZoD6zgcFQKoJHayUom0waRYZWc//peJ+
	AGIgszjifDxeUUbw/rySPP5F50WcKemJdx9yxt0vlfrGg1lhPEJdMvKRrV3aXbvH
	V9LKvm7NBXCgJBoVC7xg5y6yFjNTQeZOZtqgao8GzmK/Kl5zeTa4XumGtejG5KXw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem8frd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:35:52 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHH21671480;
	Mon, 14 Dec 2026 09:35:51 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gv7rv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:35:51 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE9Zoov25559336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:35:50 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8807A58055;
	Mon, 14 Dec 2026 09:35:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9948A58043;
	Mon, 14 Dec 2026 09:35:42 +0000 (GMT)
Received: from [9.43.76.107] (unknown [9.43.76.107])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 09:35:42 +0000 (GMT)
Message-ID: <31e9fcf0-2d88-4c42-a2e5-c094a2e0a8fd@linux.ibm.com>
Date: Mon, 14 Dec 2026 15:05:40 +0530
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
Subject: Re: [PATCH 5/6] net/iucv: don't linger when no task waits for the
 close
From: Hidayath Khan <hidayath@linux.ibm.com>
To: Christian Brauner <brauner@kernel.org>,
        Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        "David S. Miller"
 <davem@davemloft.net>,
        Al Viro <viro@zeniv.linux.org.uk>, netdev@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, virtualization@lists.linux.dev,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
 <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
 <6cdb36ca-9aee-4413-9129-21b4c80e6af0@linux.ibm.com>
Content-Language: en-GB
In-Reply-To: <6cdb36ca-9aee-4413-9129-21b4c80e6af0@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX1yNq0ffOT1rR
 k6rUWnMihpfAzV8vAsHdgj6i16STJEERD0c3D8OOXnvmZQvWQRwVrsc2w1DQGwxSQiwQsLWAzlj
 uohmKi868WitcOCKEjKgOf1bjFcCh0M=
X-Proofpoint-GUID: V_k-rK_wr0_bjaYWmkuQlSDQrCw7wp7D
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fb878 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=urn_4E4jxN3HZ05yjDgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 5KnvLwn4k02IztQcb-u5cu1ZUy8MHQhd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX8qxq11YuUr5f
 QqliQXbjOXk/6Ma/hGQAlJ6tcP9ccEF9V6snMiwgFHhljjiRdEyfNOxjJ4czUd1+b0pOqcq3BgU
 ZHO2IRCOPQ3vhN7H3cVYssOcXL2r1+A4Sk24o6XvkTX8nFmK54niOY7emNyQD6gNB8q+AXb/IY3
 rjbp1t9CSEfxkHMEJqWcx1kweRutTj7EPREr/0m7L0acbGNQ/auXplpQKvC3IjJWb5fDTiKoFXY
 TeNSv9A4q/NS6/Cjt3brK7UfUy79SRvljwhMhh/Pz8wco8M0jYcQT0k716JyPx057QVN7yFVQ7b
 NsAEVZ+uWv6bFM/C1iWJj1Gd7uhV9gnrMMGu3t7op/TK6lD1lukeZLHpri5S4HijfQUC6eteUUF
 PMhtWVIOodeUFlXHqauUc29FFbaGac+/YmCLRaUC8v+CL9PPWKGTBgHu/l4euz5hHmBwL+f6cKh
 Oge/UNxGwYwFdnWX3qQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037


On 11/12/26 8:39 pm, Hidayath Khan wrote:
>
> On 10/12/26 4:17 am, Christian Brauner wrote:
>> With SO_LINGER __iucv_sock_close() waits for the linger time instead of
>> IUCV_DISCONN_TIMEOUT for the skbs that are still in transmission. Unlike
>> the other protocols it does that for an exiting task as well and no
>> signal can end that wait anymore. It also does it for a kernel thread
>> that drops the last reference to the socket, e.g., the delayed_fput()
>> work, which can't release any other file meanwhile. Nobody waits for the
>> close in either case.
>>
>> Use sock_close_has_waiter() and don't wait longer than
>> IUCV_DISCONN_TIMEOUT then, like for a socket without SO_LINGER.
>>
>> Found by reading the release functions of the other protocols. This
>> wasn't triggered and the patch is only compile tested for s390.
> Hi Christian,
>
> Thanks for covering af_iucv. The fix looks right to me.
>
> I agree with the point the AI review raised on 5/6.
>
> I will test it on z/VM (classic transport; it does not reproduce on
> HiperSockets) next week and follow up with results and a review.
Hi Christian,

Tested on z/VM with classic IUCV.

Unpatched, a task that sets SO_LINGER to 20 s and exits without close()
blocks in do_exit() for 20312 ms, and a SIGKILL after 1 s does not shorten
it. With the patch, 2012 ms. A 1 s linger still gives 1045 ms, and an
explicit close() from a live task still waits the full 20 s.

Tested-by: Hidayath Khan <hidayath@linux.ibm.com>

Two things for the changelog. The task is unkillable while it waits, and
sock_setsockopt() will store MAX_SCHEDULE_TIMEOUT, so the caller picks how
long.

Thanks
Hidayath
>
> Thanks,
> Hidayath
>>
>> Fixes: eac3731bd04c ("[S390]: Add AF_IUCV socket support")
>> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
>> ---
>>   net/iucv/af_iucv.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
>> index ce13fe3c85b5..9ff7d73312f2 100644
>> --- a/net/iucv/af_iucv.c
>> +++ b/net/iucv/af_iucv.c
>> @@ -428,6 +428,8 @@ static void __iucv_sock_close(struct sock *sk)
>>                   timeo = sk->sk_lingertime;
>>               else
>>                   timeo = IUCV_DISCONN_TIMEOUT;
>> +            if (!sock_close_has_waiter())
>> +                timeo = min(timeo, IUCV_DISCONN_TIMEOUT);
>>               iucv_sock_wait(sk,
>>                       iucv_sock_in_state(sk, IUCV_CLOSED, 0),
>>                       timeo);
>>
>
