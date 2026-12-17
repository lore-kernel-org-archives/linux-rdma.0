Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500192;
	b=e3lGXSGoQUTEs1VNG3xGCTLxwQRdmWwhg2aA/CWVtQtL46M8Bln1dZ2RqLgKxgbbX5Aw
	 GRRoh5Pz1pocv+aXcnMtePM1f/PBXNQ3WHtL4ocftjwI194osK7eZS4iLaePjrW8Sh/XX
	 I1MdN5PadvUo2zx/gn9c0a+ueya+b4T67c8A1dvt7g35phUGS8xveA4hlv1zG2fbljGSi
	 5Z0lHKkirKd/uBqWQf8F49zfoIoAdd/5wYR9vwHkGT67V1ZFCh+gR+XQFA7Dn6ylzuNyt
	 quucY0WkjEZG9MXCtWFZDyYKypVvF4qGinCjk6KYEMie9V5jsCpQL5SKiTWdY7JZl5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500192;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LtWLoqtZNtPhLj47hSqBacrJxXrKlcae3HJX9Isw3NY=;
	b=rDyO0j4Ssuax7Y/NLQZd3a8doD+E8FDqYFpdgoYd7LWvnsMpu9yt4wLZI6tgneupYwsk
	 mpYlcVDixM+e2JNpYKvERLrpXp7BKve8imoqfl8B7tz6smiSugemNZ7ChRAIbLieW6UFd
	 OfxOqgw8cqbAtyy9t7DVnEJEh1iN2AeDkAAANQc0ue0xCv5+31m+wJQPcYaUcH2DO6EkG
	 8CWz853juJFAs5Lz8UbwduZ0lJpZdDMyv0qMvmdCzdsrOijuGZKBbOX4YovOulzkywV5s
	 HaJv9h7/ze54ZlWuQkchZVvLT4/2Z92moQpnlXl5XVD8LpsvqtgB6E3mP/iQKdXsICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=cb5sQGLh;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B18B606A329;
	Thu, 17 Dec 2026 09:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B18B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=cb5sQGLh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797500190; bh=PwALUzoN2VFXa1YZA6ptYE6knrw0I/iIrJuws3pWwKA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cb5sQGLhK+6nHabTGR3JX5N0ZB9SSB0tQP1TGe9tYfAhR1wCTuDvLgwhLOINKM6qq
	 vCFdAildIRCYX3+Rku+BeeUMelnIse7i7j+WjCFF9DF+2lrfyqnwYNazUzwH4QsjHE
	 N/AQ9VR60oPov9bq37FiiMITejDF46EqallmBSnEIQeFARkb5EkkEJs2mJ1cS0Pyjj
	 BX0zqc9iLku5lzuG+1kkYFTjGyxn8mReWFFuaw5G03Aump2f25jRHUekd39ylKEdyq
	 yRVTyDzXqdGVaQ7hbDw3jTmIJ8oY7PHIw6zdnr0CTFqkMjGIHCzcqeEInGti5UDZTC
	 QAUMTmRb7Vx8g==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 779B144C5A1B;
	Thu, 17 Dec 2026 10:36:28 +0100 (CET)
Message-ID: <080e0eba-c63d-4fc7-bc0f-ada0247205d3@corp.free.fr>
Date: Thu, 17 Dec 2026 10:36:27 +0100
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
Subject: Re: [PATCH net-next v5 2/6] net: flow_dissector: add a GTP-U TEID key
Content-Language: en-US
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-3-acassen@corp.free.fr>
 <179746571930.3147.11158875256040973287@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179746571930.3147.11158875256040973287@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 1:01 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> __skb_flow_dissect_gtpu() pulls 16 bytes, the UDP header plus the
> mandatory part of the GTPv1 header, but never looks at hdr->udp.len.
> Can a truncated datagram be classified here using bytes that are not
> part of it?
> 
> On TC ingress, flower runs the dissector from sch_handle_ingress().
> That happens before ip_rcv_core() trims the skb to iph->tot_len, and
> before __udp4_lib_rcv() or __udp6_lib_rcv() trim it to the UDP
> length. __skb_flow_dissect() does not clamp hlen to the IP length
> either.
> 
> Take a UDP datagram to port 2152 with a length between 8 and 15, sent
> in a minimum size 60 byte Ethernet frame. It still has enough bytes
> after nhoff for __skb_header_pointer() to succeed. The GTP flags and
> TEID are then read from the Ethernet padding, or from trailing bytes
> past the datagram, and key_gtpu->teid is filled from them.
> 
> __skb_header_pointer() keeps the read inside the skb, so this is not a
> memory safety problem. It does mean flower can match a TEID that the
> GTP driver would never see, since gtp1u_udp_encap_recv() only gets the
> trimmed datagram. __skb_flow_dissect_tcp() already refuses a header
> whose doff is smaller than struct tcphdr.
> 
> Would checking ntohs(hdr->udp.len) >= sizeof(_hdr) be enough here?

yes it can, as with every other key... The flow dissector checks no IP 
or UDP length. flower even matches dst_port on an IP packet without a 
UDP header when the Ethernet padding holds the ports. I will not add a 
length check for this key alone.

The check would not protect anything. A sender can put any TEID in a 
valid header. The GTP driver still drops the short datagram.

v6 will make the GTP version part of the key. An empty datagram with 
zero padding then no longer matches TEID 0. Only a datagram that starts 
like a GTPv1 header still does.

