Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857033;
	b=zhpC90P4kXmuVMDGcz0/iGjxXxMhtMX7Ht+7bEgQevCgQZJRYcxmIQWWQr0569yxs47I
	 qzApLvJ+BTTKIE9btMey51J5NkJ08nO2fm/CdjtPcD0LT5YIaxXL3+gDXDkKVhcD4J1sp
	 yVLT3CUUPV9UHb/jFAyAK8fqxy1+0AToDCPw8DVG+XAIv48oLjuX4qT2gvYXKlvaMBIas
	 3/ChAYo/TPV0rb+K8nJVjAJOPuT7o56DRgkCUBwxX8XkUnsnA99Mx8nlw84OGcf+uwcXg
	 ayOU/e/L+4nt/C7lJlSe0xiNTSsHLr7h4YeQB6FdYHSy+e3Bh/LwtB4FEjJkzQzXXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YFtnr1y/Q1irtIi7F3JBDJj2UyL1pbBiUjyADrNhRgo=;
	b=Qr/u3FtR7mDd5WKc4Q19nw+65IBukNEHdFKfk28juzIS+Ku0DCic80PTphxvOUG97JLC
	 7m4YlJVEKMJHX7vQijF2JvMFhWAJYF4Q/523ISUcV+bOILhF87NvaqbniJeP7Jat7sfn3
	 PBpSM/6e/NiS0uMHjoupsLzib/uyotBrbQImuUeZ+mWtCSnXajN/p4U7AKHXdpvuFch2H
	 H2gVHDa89sHGbK5tfLIKaCGnXzO8dQVDfxmALE8SclmZXssfSZB22/SWwy9HTdFiG9GSV
	 X4O3GJ5isW8ARK2pznEnJYWYo8UBm1uyhgfABzFzJ3n2uYEsayeLVPFIiZrEFtu2kiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Xy54gV;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20375606A32E
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 22:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20375606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Xy54gV
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so346643985a.0
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 14:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796857032; x=1797461832; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFtnr1y/Q1irtIi7F3JBDJj2UyL1pbBiUjyADrNhRgo=;
        b=Q7Xy54gVtTvWFTYwOiVzEmauKOihOnIM8hO8EQtw468jrnVmgbiybqCujpC0M7SZqO
         SE8soJWHz0U6jIFgJVA9vy8EsS9ZSsumEwa0Ur3lyRuQvUTsaOA7AAVFtI0//CYaAiNr
         d6fbdiQAQjLf4Z07DIetycHm6KUwf8ZQSI7DtT6MPErubB7h/jQed52s6aNhRmqUiRVF
         pr/9Kp+2kmOMSVv2YD4mXfUhVvvtQidkjipZTMzUEdQRZJM3g4DeVUenkyCAsIgflaYq
         XCLWn71G7BnRKzu4dLmBpCCEdVxsHbDnD8dUYAcc1kxTo4Kej0u0M6o6EPpuEpfhC2DH
         PmzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857032; x=1797461832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFtnr1y/Q1irtIi7F3JBDJj2UyL1pbBiUjyADrNhRgo=;
        b=NDHvIJEab9w8f6z61Xb9C6t37LUhtwEjlxvRe1Q/N3EkCpAO8mgPu25g4ljCNmwcXJ
         rXKFVbAuogAbCz3ZJ4hw39Cru0RUQ48BI83LuJ/aoU0XNO6lA17J55nB/WO1nynreuJD
         i/57xaw9gRN+nRb5tkoAjf4bUBFTZQb+9Bn+XDJFXjhwQwRG7F6JVQ1JakwJnTnbKSPm
         7zNQaKOqUvusErwprOV73vsb0kdAFiCOquA2nIO+U7z6jhP61pq4pjJw0EP3pfZRMEhu
         T7fBfBuQTE9ECC9qGzcvv1hVVTbs7hM0uCXRfOlPkyQBOcMxk0vm0HFxDI6dyMGchs3W
         v8qg==
X-Forwarded-Encrypted: i=1; AL+hErGHZBcNhYQbzUABMxYgU8ZULnNjg6Yo3sl+bI96+4AsYlO82/7SUfLmbupYUVsz/i5t8zb0LyoxS9Bk@vger.kernel.org
X-Gm-Message-State: APuU4Z92ArtVJL5P4RvnKliVh8lpFhu7jgrW+At/DuZDCSUxkWdcWljb
	OWpdB+eX/qA8eqNlQVULGAwsSaJVre9fVUcO8/1yq9yFlBFuMrrlzCWhdDAiLfbETZaJ74N0mnP
	+NeP31AqWdw==
X-Received: from qkaq11.prod.google.com ([2002:a05:620a:aa0b:b0:93f:37b4:3bb3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:40c9:b0:949:5db7:b328
 with SMTP id af79cd13be357-94ac2f41c6cmr777353585a.32.1796857031818; Wed, 09
 Dec 2026 14:57:11 -0800 (PST)
Date: Wed, 09 Dec 2026 17:57:11 -0500
In-Reply-To: <axmrkbkP/RFd83Xq@devvm71050.cco0.facebook.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207224731.1740952-1-toddfreed@meta.com> <willemb.1e312eb5c5e68@google.com>
 <axmrkbkP/RFd83Xq@devvm71050.cco0.facebook.com>
Message-ID: <willemb.1126864f9738b@google.com>
Subject: Re: [PATCH net-next v4 00/13] psp: introduce socket-less associations
From: Willem de Bruijn <willemb@google.com>
To: Todd Freed <toddfreed@meta.com>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, 
	Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, 
	Daniel Zahka <daniel.zahka@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Dragos Tatulea <dtatulea@nvidia.com>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org, 
	Mark Bloch <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>, 
	Pedro Tammela <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	"=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?=" <ast@fiberby.net>, Qingfang Deng <qingfang.deng@linux.dev>, 
	"=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?=" <toke@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>, 
	"=?UTF-8?B?Sm9uYXMgS8O2cHBlbGVy?=" <j.koeppeler@tu-berlin.de>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Alexandre Cassen <acassen@corp.free.fr>
Content-Type: text/plain; charset="utf-8"

Todd Freed wrote:
> On Tue, Dec 08, 2026 at 19:50, Willem de Bruijn wrote:
> > In general, tc offload mirrors a software path so software and hardware
> > behave the same way (e.g., for exception packets and netdevsim testing).
> > This series adds a fair bit of core stack support to handle egress
> > transport mode in software, yet the planned switchdev modes (ingress
> > encap and tunnel mode) would be offload-only. Is the sw path here
> > expected to be actually exercised, or just for testing / tc rules.
> 
> The deployment I am building for is with switchdev mode, and tunnel mode
> rules in hardware, with skip_sw encap rules on the representors. The
> follow-up adds offload support only for that setup. So, the sw egress
> path here would be for testing only.
> 
> > On ingress encap specifically: in switchdev, a VM's transmit arrives on
> > its representor's ingress, so the tx rule is encap on ingress followed
> > by mirred egress redirect to the uplink. Patch 6 notes that software
> > drops encap on ingress because IP routing would overwrite the dst
> > carrying the PSP association, but mirred redirect bypasses IP routing
> > (similar to act_tunnel_key set + mirred redirect). Could software allow
> > ingress encap for that redirected path, and only drop if a packet
> > continues past tc ingress into the local stack, rather than making
> > ingress encap offload-only? (which also breaks the sw/hw parity which
> > questions the reason for implementing sw egress support).
> 
> Yes. I had blocked encap on ingress in sw to avoid packets marked
> skb->decrypted reaching the local stack. With the tunnel device that
> will be substantially easier, since skb->decrypted is not set until the
> tunnel device transmits to the psp device.
> 
> > On tunnel mode: skipping a virtual netdev makes sense for transport mode
> > only. Once tunnel mode is added, though, there may be outer headers,
> > routing and neighbor lookups, fragmentation, and MTU to handle (unless
> > always fully end-to-end). Other protocols (like vxlan or geneve) pair a
> > tunnel netdev with tc for this rather than doing tunnel encap in an
> > offload-only tc action. How do you see tunnel mode fitting into this tc
> > action, and would it make sense to work that out before settling on the
> > uAPI?
> 
> I had tunnel mode as offload only, with the routing and neighbor work done in
> the driver when the rule was installed. I agree that the tunnel netdev
> simplifies these areas.
> 
> Ok, given the above, I am thinking about restructuring as follows,
> 
>  * Drop act_psp transport mode. There will only be tunnel mode.
>  * Add a PSP tunnel netdev (ip link add DEV type psp), collect_md like vxlan or
>    geneve in external mode. It builds the outer header, and routes the
>    packet. Decap rules go on its ingress.
>  * The psp encap action becomes like tunnel_key set. It attaches the
>    association and outer addresses, and packets are then redirected to
>    the tunnel device.
>  * This gives tunnel mode a software path, which the offload mirrors
> 
> This series would add socket-less associations, the tc psp action, and
> the software path (including encap on ingress). The following series
> would add mlx5 offload, as before.

Great. Since PSP is hardware only, if software mode is never actually
intended to be run, not sure it would be worth a lot of extra complexity
in the kernel path.
