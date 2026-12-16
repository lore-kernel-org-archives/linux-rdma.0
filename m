Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400357;
	b=HWK9MSUm5auaL68hTpERhdtypjB8kV4lDrVziVApxOcGQG2Y1Ig7QZjW6yUPN10bIMTo
	 PB0Ms5zJFJ/BzF59Yl+GqLSNQFMNomwYVW5bjEthEPn6dw0kv1vycgVurYfIFu/057/k8
	 n0YX6F5Pms1PjabrLIkyE1lwq4WaevbGifYacX7JkJ9+RF2gAEN6xzHmDH3hzNoNquwFK
	 qJBWIzM48D5oQAdsqFrPYO06/4EwIvpTn6LcXXlKLCwMTturL9nv81f49CL3IoVQyawzT
	 RJ2k1eUlq1qQfyWxFlHNuBqJxbK86zRvkELiY3yFeDAA56W/G3QJxDR97yJsS8obhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400357;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EZacpOOAfZSAwT+xPV43v8sLA0V8X6qx3RiVZZHp84A=;
	b=hu4cwrtDZjSkIwvIuSrtqVy9bEJM5OQWbMzWucRr5F/hvGIXON7xTQOFDC1i4gRGkU7e
	 nPaX+3KqzWacraEO43ka2S3kRqDZ3hReXWZ+pP4ZVzRDo2be7ewTdSkGo/sWr6yQdRgNF
	 LCaq5LzSbsNsrWuVLMMnDWTO87tgbV+omR3ffeH/Ioml0JIWrjshs9H/ZbBb2OgX6MlJ8
	 bfIQDiE/9CcwE7a67xq4gLBIi/iw9eQKQdAmjmX1sRtTGuRktDHvZ/2aDy331vtQC10z6
	 Rx6vv/UuEcnmUeDkZpFXbpMiAX4B0Yx+Hs7hViZosPsBUqPmWw7rHTZtvOX/pYeYR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gNd63igU;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C947D606A31D;
	Wed, 16 Dec 2026 05:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C947D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gNd63igU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797400347; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=EZacpOOAfZSAwT+xPV43v8sLA0V8X6qx3RiVZZHp84A=;
	b=gNd63igUCByThscqss/YF8CZDZNkaq0nV1WPiVoo7l7ZXvENOtDO5GjJ/uv5W8pvrYYbf+tfTPe8Ib+qxX8+yMF34itBQJWOKqFnb7SH9LJa+5HEAQAkHDgwjE1VAJ0IlQPpNzWaqWfNkhAAMKSkdf6iOM9eVI0MiHEdeprNI2g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XHWubU1_1797400346;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XHWubU1_1797400346 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:52:27 +0800
Date: Wed, 16 Dec 2026 13:52:26 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Simon Horman <horms@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org, hidayath@linux.ibm.com,
	pasic@linux.ibm.com
Subject: Re: [PATCH net-next] net/smc: make the SMC-R LLC wait timeouts
 configurable
Message-ID: <ayInGvnFa-SpqxJA@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261215053429.28527-2-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215053429.28527-2-mjambigi@linux.ibm.com>

On 2026-12-15 11:04:30, Mahanta Jambigi wrote:
>The SMC-R LLC waits are hardcoded: the CONFIRM_LINK exchange that
>confirms an additional link waits 5 seconds and all other LLC exchanges
>2 seconds. On a busy fabric, or when the response is delayed beyond 2
>seconds (for example, by an intermediate virtualized environment), the
>wait expires before the response arrives, and the caller then deletes
>the link, or declines the connection and falls back to TCP.
>
>Expose both as per-netns sysctls, keeping the current values as defaults
>and allowing them to be raised to 30 seconds. The flow wait, which uses
>ten times the steady-state value, is capped at 90 seconds to stay below
>the default hung-task threshold; the client's first CONFIRM_LINK wait
>uses twice the steady-state value. A link group samples the values when
>it is created, so a change applies to link groups created afterwards;
>the values are used only on SMC-R link groups. The CLC handshake runs
>before the LLC exchanges, and after a failed LLC wait the server's
>DECLINE is already queued when both peers use the same value, because
>the client waits twice as long as the server. Log a rate-limited warning
>when a wait expires, naming the link group, the expired timeout and,
>when waiting for a message, the caller.
>
>Tested on SMC-R links with the default values and with
>smcr_llc_wait_time=10: a 5 second delay on the RoCE path made the SMC
>connect fail at the default value, and the application fell back to TCP;
>at 10 the connection was established as SMC-R. The timeout warnings were
>exercised by delaying and dropping the RoCE path.


Hi Mahanta,

I agree making those timeouts configurable provides more flexibility.

However, I doubt whether a fabric with such delays is still suitable for
SMC. Have you seen such cases in the real world? And even in those cases,
would enabling SMC still be beneficial?

Best regards,
Dust

