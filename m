Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786123;
	b=ERK8y6yawwwKbcjOz606AU0gzf6bzcafNNnU08u0gLlYaEh+kiHucK3NODHe8u19SoCy
	 YYPOI9+GJvF6Upfl16bKD4K55f4Bpzozxu9rBu7CyLU8m9Zi9EBn3h1pW/psfIZDEX7PM
	 ON55JF7rhacritBErmQHwmC2w9IAHRJXXcxfIVUHkrE00u+vKob+CDvwiOsUP9Sr2TYGy
	 yR4hByFyrQ26WNA2aChD+Kw8h9uEYEL8UTFNfHH9mHUFnNDmuIvCUYo1Q64JY4qQJsktq
	 K0KDUPbQOuPkkuWGBZgAgIJEKQxKuW/nk+IMdt2/OXMDPN0XMYSj9w/dtQdzPFfnsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dqw9Qt2zTYgW7K4X9vBYqcmtNoFFGzai2t7mXQdY3T4=;
	b=Lnsnb+gAPklSa+2duutf1hYFT5Hhk3p+hzxQWAGURA/Z8QFl7/Q71k2Vubp1T5ZoUhTI
	 6e9zhCWp6xsLxDtz4RvQQulL1bRTMpgvhR6DgdJ96hDuIrrsqH7pUroN7X9SM+Y10uY3E
	 fk54EDtBrqWfCSmhg/rmws0O+ZWMoNxsBTQzbP7o5O/magvJsQCQ5sQ81HOY+aIaq9tQC
	 VARIM5qTY2IyFeCVxjK7MVR84vq6bSVXLKnhEEO+hmhxnHJcCO9UxUkHap1WieUbIZ13r
	 ju/AjecEeGsUdr76UU6QIk6x2xqXjkIuU72O8sZAteVah1naoK2PFltOSM2ppepeMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqOlr3xk;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186E7606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqOlr3xk
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Dqw9Qt2zTYgW7K4X9vBYqcmtNoFFGzai2t7mXQdY3T4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796786121; v=1; x=1797390921;
 b=FqOlr3xkAnKJNqWil//U5bsgVsDGCNQmHBv6Vc6yt5yyCryQFUVN4a8crevzyMO2/qvdqXu7
 hYZFf3DJrmOTAp/dVUjgCDzzi6a85WdfIffrMulsP4jK/mIQs3NUbKejEwyZQmxgXZJ0FOKXgNk
 gfaYlWlVDLpsbpV59CZtcy6k=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27d461ceabd45867;
	Wed, 09 Dec 2026 03:15:18 +0000
X-Mizu-Trace-ID: 27d461ceabd45867
X-Migadu-Flow: FLOW_OUT
Message-ID: <197245d5-7995-4353-bfab-1020b46b96ac@linux.dev>
Date: Wed, 9 Dec 2026 11:15:06 +0800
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
Subject: Re: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
References: <20261208142225.866279-1-omermetekaya0@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208142225.866279-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 10:22 PM, Ömer Mete Kaya wrote:
> skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
> and other queue writers update this field under the queue spinlock using
> WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
> hold the queue lock race with these writers.
>
> This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
> calls skb_queue_tail() on qp->req_pkts while get_req() calls
> skb_peek() on the same queue without locking:


As the comment of skb_peek() says:
   You must hold the appropriate locks or have a private queue to do this.

So the KCSAN report is telling you that rxe uses the API wrongly.

