Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549080;
	b=fRTb5pXf6oVJus8AhtDsW5wSnvXfS33IYvni1mUhcdYFgxDIzgwS8RD8p0jqSifDxedY
	 7+bZ7D4XyLxM1PlqPu7BkIQceXVdzEKt5/Q0PYmMu++BEwjjERBwftfaTqyR/FgJ+r+hC
	 BhhzypPJcy9T01rKDtUiVEtC/vvw9EyVZkCXUylcOG2i86Y3VYDvd8jdvBemSohTgvJBY
	 zUhkYkWsqgdxPZIPXVQdDQtQv89mdQzyYTA+NzZVmsFlsFfc+tP0BqsYe0w+wqP5meEi6
	 74EyhpjPRgoZoGpESg8JXBR7G9NI+o+JU9nfbEQKnAaZJgjkcyyU7o7eUKH3/2Jltkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Dg0Z3diVla6Az8g5lxwWdburHpqJT6R7zAvme21sq8=;
	b=0Quv114KgsmL0ObkHeuI5GObBEZjRoc8qbdRoAdqS4kE2Cuq4dwPtEp/i8WRJU7EpKSU
	 jvFOS6n5uU0c8nmtE55aQprJcWwbid+IvVCBXVDnkZNVuuIuJAhSaz5FEwxIiWctV75Kv
	 zLDQpTgw/NmN8+VSslLYuJnRYCWPMdWB9JsJV0RY0gf+jhBxl/0SKClIuwG5m7x/g7jxw
	 RDPIFxWi3FY49b4p8EkPDkT2ewElEMSFGjG3/EpWz2nfqBcXtFXiuliNt6xN1SGid8d7L
	 x3UvHGCaqC17GPQo7A4rqVPC3YJ1cDlTcgni1oEG5D2IfC3vCXJYdZvftl/17kN5LEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYA3iMEZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADDC606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYA3iMEZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3982048f8f.0
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549079; x=1799153879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Dg0Z3diVla6Az8g5lxwWdburHpqJT6R7zAvme21sq8=;
        b=cYA3iMEZm2bpxIBI5YDEycjmVjhu1SBIXZ3reK5olEWdfUfVmaIzcAizOpjkS42kQD
         3Iu/4ruPB9Jy9eVxrpwSPizi+jkwZLQXD/nHdrt0ua1mHjc27RPTvQkwcki4+TmPj/7+
         A6aiBw9XsvLh85K6p6XvDq+/IGCcHeJOdnwUlpfgndV2Nak5BmuDfukzRVaVpKxoHL6h
         kigLT7con70tVxSRIiDDwm5gZmiDk7jVf6Vr1Oa5fZpoREY5Ed+WEbHCGC8fWv+zo7lk
         qjDhH1hb+1VtptzsEXI92TfJ690Z8tKSWkhnghiBBr4T3XF2Nw6Zv7E7unQAmQS/plnf
         ymqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549079; x=1799153879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Dg0Z3diVla6Az8g5lxwWdburHpqJT6R7zAvme21sq8=;
        b=0VoQbpCIYjsqZsHYfl+xpsPnJqmHyvsynr28wsk6k8YjYad9mchnDC6BLk8VM7Cdut
         2+qfTOfUW0rsMVaP6YiYy/usRZy4cv7PVvVKiDvRTmS/UpCc5X7DZ7IKyntuR+R8XRnF
         IT9UTr0P/My71415F01LdVaBx4rqUgqDC+63RAY6B5FeRaNI0Mx0/q2Us/P6QPbCNCqH
         MsmKrr7W9I2nRuxYrX+Y83ty52uBKeui7GdWzByXgwIBGXfjyKXM9kAJHrVl5DGk3tjx
         BBxFd3INQKllM7nZ+6VhG73BBZFmUX2du66AwjTWK26N0dxAYfVxDqZHNdFBhZXgM8a9
         lPCA==
X-Forwarded-Encrypted: i=1; AL+hErHdMlQi1lwFcpxiG/2LQcrBQzaceLXwlO0LgshA2YHP1ItuamoaMB+ajHHYM+7HjBOnG070jYOEDYE0@vger.kernel.org
X-Gm-Message-State: AB4q+uFZCvOfKBgebEBLZCFRCkuS4rvSOy06BNJe43DBVJnvJxKGN2DC
	xDKrjbt4tMzS6ISeWTWHInzREEByoC9XblIbCaiIt16vHi3shBLj/ohp
X-Gm-Gg: AZFdTZcmlS+5+0npQu8AgP4w7mrHZlBZ0DQI5Yx/gsMtHCs0UOWLgrsphwIvgaobMQf
	nt1b+0OSlfR9FcGjoYOBo60Tijc1kMziBZMSnu0fh/wvxPXDoO9Ys7KrIqjDzvLcaroC4PCW1GI
	XwQO9kxp9ojrOJhtfvLj0KrU8rYU0dYNfhaC+3xsTYVyy8u2bodIdxleRr9qpTAlvVw1dMB4WuP
	wBtpciaV/IV2LHb6+eMgyNt14DkPrQf01i3pmcuAWt6eopZxIksMoSsgIEpAtZrZ1WEcc3bI9RX
	Z3R3eg7hSYPrVMqffIDPEBiZVUVCJ/4uFO0nNDhIpA5D2sIm4nek/uglba9xXBudTxJaV4zqXaO
	GzpzccVOX2YgMp92aXtglz/yF59M7iPH76G7zbbUFjJ7cUb4bmAGnpB6EZBMoXHjAtOuiovSnSt
	I4H9IINFSoGIUB2T8BUTky7tiv0sPMxDM0gU+SY5l2KICKmW+kAwPcStWWD/J/yWRxcEKmUDBXT
	QO+olTUPDhZ4ZdfC/ia3pJk9b1nkvJM2RqP/q8giT0l4erh/pjC/of3EiK0VW9xDP85aU0IX+Th
	jEYrLMaMOLf1IrHic0uD3XhdT/0abR+7+Wbg1/eQ9OMZtpJ0fPxTXi1OouDU
X-Received: by 2002:a05:6000:288b:b0:4f1:382e:8708 with SMTP id ffacd0b85a97d-4f1382e8a30mr32533314f8f.51.1798549078614;
        Tue, 29 Dec 2026 04:57:58 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm40455925f8f.11.2026.12.29.04.57.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:57:58 -0800 (PST)
Message-ID: <b396cb55-9009-402e-a16b-d7d441004284@gmail.com>
Date: Tue, 29 Dec 2026 15:57:55 +0300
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
Subject: Re: [PATCH] IB/mad: Flush the CQ work before destroying the MAD QPs
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Jiale Yao <yaojiale02@163.com>,
 Li RongQing <lirongqing@baidu.com>,
 Michael Bommarito <michael.bommarito@gmail.com>,
 Ira Weiny <iweiny@kernel.org>, Doug Ledford <dledford@redhat.com>,
 Christoph Hellwig <hch@infradead.org>, Sagi Grimberg <sagig@mellanox.com>,
 Hal Rosenstock <hal@mellanox.com>,
 syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com,
 linux-rdma@vger.kernel.org
References: <20261224205340.1878631-1-omermetekaya0@gmail.com>
 <20261229095309.GC20225@unreal>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261229095309.GC20225@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/29/26 12:53, Leon Romanovsky wrote:
> On Thu, Dec 24, 2026 at 11:53:19PM +0300, Ömer Mete Kaya wrote:
>> The completion handlers return early once the port is off
>> ib_mad_port_list, but nothing waits for a handler that has already passed
>> that check. ib_mad_port_close() can then destroy the QP, and the handler
>> uses it in ib_post_recv().
>>
>> This was safe while completions ran on port_priv->wq, as destroying that
>> workqueue flushed them. They now run on ib_comp_unbound_wq.
>>
>> Flush the CQ work after taking the port off the list. Any later run sees
>> that and doesn't touch the QPs. Do the same when opening the port fails.
>>
>> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
>> Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/infiniband/core/mad.c | 2 ++
>>  1 file changed, 2 insertions(+)
> 
> You sent two patches with very similar fix without any explanation which
> one is the real one. So let's drop both of them.
> 
> Thanks
They are independent but on the same removal path. Neither one fixes the
other bug.

Thanks,
Mete
