Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244455;
	b=X/U60tGTqIN4PLm5Tmfzrk2qpnsnRqvD67Gzxt6Dc4EDP4Vo1Qv8QTJrdJGLwNIFsS/j
	 9aqh3NnsnxiybQ03uYv0XoLn5kxRa1o8K3yyGAEPp29e9fWcrKPM/he1iuScse+fCSqQA
	 QDIkWTomvQy9iaHGLxTY31EKgUF/A3KpD1vA8+RI2MfdlLW7OfEi8pDEDu3Y3qPCC1FoO
	 hZ08WTYE4/FmiAsihd/sFlruIzJbBwXmz3plKkP9VHIqHXIv5ezq3yGxdZrbVhk4x4pwx
	 upcYx2x/TokJW3f3tMImDClbyPbV5+klB5In6shCqNWUB0vvQd1503QkmTP23fzRGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244455;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4R39EuFPHQx0cTUlSGKP6YnfBPp7r31Mc96zLywZ4Ys=;
	b=V32odkghde2eKi69dbEbyKUqxPl2m5z4UtndKL3D1oUQ0wMZYVV8oVgJsMoYpUII9tdG
	 Erj8JMGer+vrz+Ytzdxh/AsycEiQvy8SXJPfUT8W37xwJZy0t71Zl0+m6BF+0S493jCqu
	 rSgw/3Lt38vXElgQlceJ17VjNIONnQqajaddwFYG2zWFDQhoWYtEdu+7jEJXBJHO//n+w
	 nd31jPsbUO0fgHuBl30/6HPwF+FuuBHX7EHde+MSqyIaGXPBFlkd8P+rGk/Pce66uuipt
	 4+mDPUYO0OSTt39uN63JJxXEOFphPx80rYiUL17lTp33ckuYcY/TIdEoBRhKVRqJsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=tJvebl1T;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC74606A322;
	Wed,  2 Dec 2026 20:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=tJvebl1T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796244445; bh=REPUmJvX6xvxwQGon47wevCFzGkjqjkHdWGXTrPAME8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=tJvebl1T3JpKWjwACJFH4vZoQwTGWuXHSqj9MxFpqafUc4iW2DqQNZGjSIfuLedJ6
	 uZJNHcferMUJuJbXNBM3htF6ZvDWjc13dT4Ib/eBDnwBRVkjImZP34nepuhl6Lx2+H
	 /4yhlVvfrJDIG0h4oQMYFs+QU6Of7dmIMV2dp42ok1v+Q3XXPI55v/8CEZ1NdYCgXq
	 tM0AAeKjThT3en6mPXascVQU3PKGFequNl/TCkl9zuYggvQns/49deUF7CodIERoGT
	 33879WjWWU5iICbW3uSQOSySr+P0aDSLNFBNfGvHTXEEh9XsUaTCea61qF3NurVXm9
	 wzd3yZvi7RJRA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 8DDAC44C00EE;
	Wed,  2 Dec 2026 21:47:23 +0100 (CET)
Message-ID: <fa6f8511-ce1b-42f1-b057-a5d60a767290@corp.free.fr>
Date: Wed, 2 Dec 2026 21:47:22 +0100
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
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Todd Bert Freed <toddfreed@meta.com>, Matthieu Baerts <matttbe@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>,
 Donald Hunter <donald.hunter@gmail.com>, Dragos Tatulea
 <dtatulea@nvidia.com>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>,
 Pedro Tammela <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Wei Wang <weiwan@google.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Qingfang Deng <qingfang.deng@linux.dev>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
 Hangbin Liu <hangbin.liu@linux.dev>
References: <20261124221758.3230929-1-toddfreed@meta.com>
 <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 8:34 PM, Todd Bert Freed wrote:
> Thanks for the heads-up. I've applied both, and the two series are
> compatible, and can be applied in either order. All of the conflicts
> are additive.
> 
> Is there some kind of change I can make, that allows both to be
> exercised in CI? I don't think so, but please let me know if so.


thanks Todd for your action, let me know if I can make something on my side.


>> Before sending a new version, please ping me to know what to put in
>> place there.
> 
> Will do. There will be a v4 of this series in the next couple of days.
ack. a v4 is planned my side too for the end of week.

-- Alexandre
