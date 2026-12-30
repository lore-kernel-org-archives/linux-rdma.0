Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633558;
	b=Ig36HcE6uQ+cn1krk8GugDELrtk+edbkZd8KzRuFu4OoAabH+iqP+O8jApkcGJKmFB2t
	 Ews9JHbYRwdQkncWT4qOhfIt/RDA66pwypZwg7BYQnhfsXuQsMQfdfLIXOF/j1ro4df06
	 bwlUa9jK8b6CoU+KN67x6TYiMYYSVeNXC4xcbL9XtCOQLH2Hs+qjCsAl/H1YMcmdDGE1V
	 u4Ws4ajgV2TSY02UxrNtkFqgqZf6zgdRsoIE41VHhfZq6JDkK6EWPhhLIGk/eNou1sabj
	 Uk8q94I4cwPCcRXHZITKpU7VB9lW+Nkszkz6yYqtfVXEzTYw4zUgKjHHw1a5Pfm9Sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633558;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xNbK5bXzHWpj5oqA7VkCF5JF/thWWEEEnjKwWLXR7cM=;
	b=Ld9cCFZLc1vdAe6GK5c2M45MI9deNIM+F3s0m3OayIpb4AM0ftCR9JRavSErRYFuH6xy
	 jXFbQvhnFrDsgp4RdDqoBp2S6Bfn5T5CU1r+jgTSQbbSRgbeIed0DEyXjCm12uxLo8Zig
	 +MWrmNrb2Zu3t6D6vcEfUkO6Ue3l337liSptQYjyJ01obj9yQ6C8KloXiiLDaRIpK0Oy8
	 3He9sva47//oVgR+a7ads4zFh7NRkmGHpjfg/JrN71kdqo0O6tTuEzHV+AYVuRVgZldGj
	 SDA6Orc4tTO/rBWzFNhzV1VhjSRvW80XLO+WNPDUDlAwix2D5eFrbz5jChQJ4RiGDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwQ1kUaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54408606A31F;
	Wed, 30 Dec 2026 12:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwQ1kUaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F5F1F000DA;
	Wed, 30 Dec 2026 12:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633557;
	bh=xNbK5bXzHWpj5oqA7VkCF5JF/thWWEEEnjKwWLXR7cM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NwQ1kUaQWot29sBqiDrijhgnOWuW0kkY/z6U94N6MfCK6CFANBRcfQdgh/5OkX72Q
	 VZjirAIAOsc1IwXC9ybnvWoVFv1eJRblHdx4i9lX7V3MMuk2hHB/ljt8+ZzdK916aB
	 AQwOKw/fTfRq6zcL8LKlAG9ituzxr/qfKYACON9m9bo9tqya6BAcZNI6WykuKu5Ssd
	 KRT+kxActJqKfx0S96/Vcg18ZgzQesfW7s4TdTowAaBEi4PrHOitSVkcRZHLtdIVso
	 Uf9R/7vhnezY6ADT6zcazd6WT0y3HmuqFjDru5is8cjSkX7r47h+aPZVMPUwazF64H
	 5qnp1FSkN+71g==
Subject: Re: [PATCH net] rds: isolate congestion maps by network namespace
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, achender@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Wed, 30 Dec 2026 12:25:56 +0000
Message-ID: <179863355682.2435140.9090515858752534463@kernel.org>
In-Reply-To: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (6) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch scopes only one of the two congestion-notification
  mechanisms to the network namespace.
- [Low] The commit has no Signed-off-by tag.
- [Low] The commit message says the issue 'was found with static
  analysis' but does not say whether the bug was reproduced or whether…
- [Low] The comment above rds_cong_lock in net/rds/cong.c says the lock
  is 'only used' on connection buildup and on map changes.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but for loopback
  connections between two different non-127/8 local addresses,…
- [Medium] This problem wasn't introduced by this patch, but congestion
  maps within one namespace are still keyed by address alone, so the…
- [Medium] This problem wasn't introduced by this patch, but
  rds_cong_remove_socket() is also called from…
- [Medium] This problem wasn't introduced by this patch, but the UAPI
  header documents RDS_CONG_MONITOR as taking a 64-bit port mask, while…
- [Medium] This problem wasn't introduced by this patch, but RDS-TCP
  reports every port group as uncongested on every bitmap update.
- [Medium] This problem wasn't introduced by this patch, but the
  RDS_CONG_MONITOR option changes the enable flag, the monitor-list…
- [Low] This problem wasn't introduced by this patch, but rs_cong_notify
  is modified under rs_lock and read without it.

--

rds: isolate congestion maps by network namespace

This commit moves the RDS congestion maps from one global tree into a
per-namespace tree, and limits explicit congestion-monitor notifications to
sockets in the map's namespace. Maps become refcounted, with references held
by the namespace tree and by each connection until its final free. The
namespace's references are dropped from a new pernet exit callback.

> This issue was found with static analysis.

[Severity: Low]
This isn't a bug, but could the commit message say whether the problem was
reproduced, and whether the fix was built and run?

The patch moves congestion maps from module lifetime to refcounted
per-namespace lifetime. It touches the connection creation failure paths, the
final connection free, socket close and netns teardown.

The note below the --- line says LLM assistance was used.
Documentation/process/coding-assistants.rst asks for an explicit statement if
the fix could not be built or tested, or if no reproducer could be produced.
Documentation/process/generated-content.rst also suggests describing how the
submission was tested.

> Fixes: d5a8ac28a7ff ("RDS-TCP: Make RDS-TCP work correctly when it is set up in a netns other than init_net")

[Severity: Low]
Is a Signed-off-by tag missing here? The Fixes: line is the only tag in the
commit message.

Documentation/process/coding-assistants.rst makes the human submitter
responsible for adding their own Signed-off-by to certify the DCO, so this
looks like it needs a resend with the tag added.

> diff --git a/net/rds/cong.c b/net/rds/cong.c
> index f7634ce3ffc10..ae3f0ff0786f3 100644
> --- a/net/rds/cong.c
> +++ b/net/rds/cong.c

[ ... ]

> @@ -99,12 +100,31 @@ static DEFINE_RWLOCK(rds_cong_monitor_lock);
>   *  lock masks interrupts.
>   */
>  static DEFINE_SPINLOCK(rds_cong_lock);
> -static struct rb_root rds_cong_tree = RB_ROOT;
> +struct rds_cong_net {
> +	struct rb_root tree;
> +	bool exiting;
> +};

[Severity: Low]
This isn't a bug, but should the comment above rds_cong_lock in
net/rds/cong.c be updated for the new role of the lock? It still reads:

 * global to simplify the locking.  It's only used in the following
 * circumstances:
 *
 *  - on connection buildup to associate a conn with its maps
 *  - on map changes to inform conns of a new map to send

The lock now also protects each namespace's tree and exiting flag in
rds_cong_net_exit(). It makes the lookup plus reference acquisition in
rds_cong_from_addr() and rds_cong_remove_socket() atomic against that
teardown.

Could struct rds_cong_net also note that its fields are protected by
rds_cong_lock?

[ ... ]

> @@ -203,13 +223,32 @@ void rds_cong_remove_conn(struct rds_connection *conn)

[ ... ]

>  int rds_cong_get_maps(struct rds_connection *conn)
>  {
> -	conn->c_lcong = rds_cong_from_addr(&conn->c_laddr);
> -	conn->c_fcong = rds_cong_from_addr(&conn->c_faddr);
> +	int ret;
>  
> -	if (!(conn->c_lcong && conn->c_fcong))
> -		return -ENOMEM;
> +	conn->c_lcong = rds_cong_from_addr(rds_conn_net(conn), &conn->c_laddr);

[Severity: Medium]
This is a pre-existing issue, but does the loopback receive path record
congestion in the wrong one of these two maps?

This concerns a loopback connection between two different local addresses that
are outside 127/8 and are not ::1. rds_loop_xmit() in net/rds/loop.c hands
the sending connection to the receive path, with c_faddr as the destination:

	rds_recv_incoming(conn, &conn->c_laddr, &conn->c_faddr, &rm->m_inc,
			  GFP_KERNEL);

The receiving socket is therefore the one bound to c_faddr, but
rds_recv_incoming() in net/rds/recv.c charges the message to c_lcong, the map
for the sender's address:

	rds_recv_rcvbuf_delta(rs, sk, inc->i_conn->c_lcong,

The other users look at the map for the receiver's address. rds_sendmsg()
tests c_fcong, and rds_cong_remove_socket() looks up rs_bound_addr.

Doesn't this mean local senders are never throttled by the receiver's
congestion? The bit is set for the sender's address and the destination port
instead, so remote peers of the sender's address could get a false -ENOBUFS
for an unrelated socket.

> +	if (IS_ERR(conn->c_lcong)) {
> +		ret = PTR_ERR(conn->c_lcong);
> +		conn->c_lcong = NULL;
> +		return ret;
> +	}
> +
> +	conn->c_fcong = rds_cong_from_addr(rds_conn_net(conn), &conn->c_faddr);

[Severity: Medium]
This isn't a bug introduced by this patch, but can two different IPv6
link-local peers in the same namespace still share one map?

rds_cong_get_maps() passes only the namespace and address, and
rds_cong_tree_walk() compares only the address:

	diff = rds_addr_cmp(addr, &map->m_addr);

Connections are separated by interface. rds_conn_lookup() in
net/rds/connection.c checks conn->c_dev_if == dev_if, and the TCP connect
path in net/rds/tcp_connect.c uses c_dev_if as sin6_scope_id.

If fe80::1 is reachable through both eth0 and eth1, a bitmap received by
rds_tcp_cong_recv() from the eth0 peer overwrites the state for the eth1
peer. Can that give a false -ENOBUFS in rds_sendmsg() for the second peer, or
erase its real congestion state?

The local side looks similar. Two sockets bound to the same link-local
address and port with different scope ids share one congestion bit, and
closing one clears it for both in rds_cong_remove_socket().

[ ... ]

> @@ -267,6 +306,10 @@ void rds_cong_map_updated(struct rds_cong_map *map, uint64_t portmask)
>  
>  		read_lock_irqsave(&rds_cong_monitor_lock, flags);
>  		list_for_each_entry(rs, &rds_cong_monitor, rs_cong_list) {
> +			if (sock_net(rds_rs_to_sk(rs))->net_cookie !=
> +			    map->m_net_cookie)
> +				continue;
> +

[Severity: Medium]
Should the default poll() notification be scoped to the namespace as well?
This check covers only sockets that enabled RDS_CONG_MONITOR.

Earlier in rds_cong_map_updated(), every map update from any namespace still
does:

	atomic_inc(&rds_cong_generation);
	...
	if (wq_has_sleeper(&rds_poll_waitq))
		wake_up_all(&rds_poll_waitq);

A socket without RDS_CONG_MONITOR, which is the default, compares against
that global counter in rds_poll() in net/rds/af_rds.c:

	if (rds_cong_updated_since(&rs->rs_cong_track))
		mask |= (EPOLLIN | EPOLLRDNORM | EPOLLWRBAND);

After a congestion update in namespace A, won't the next poll() of an
unrelated RDS socket in namespace B report EPOLLIN | EPOLLRDNORM |
EPOLLWRBAND, with no data and no congestion change in B?

It also wakes every poller in B waiting on rds_poll_waitq, and lets B observe
congestion activity in A.

The commit message says congestion-monitor notifications are limited to the
map's namespace, but doesn't mention that the poll-based form stays global.
Could the generation counter and the poll wait queue move into struct
rds_cong_net?

>  			spin_lock(&rs->rs_lock);
>  			rs->rs_cong_notify |= (rs->rs_cong_mask & portmask);
>  			rs->rs_cong_mask &= ~portmask;

[Severity: Medium]
This is a pre-existing issue, but is portmask accurate when the update comes
from RDS-TCP? rds_tcp_cong_recv() in net/rds/tcp_recv.c always passes all
ones:

	rds_cong_map_updated(map, ~(u64) 0);

rds_ib_cong_recv() in net/rds/ib_recv.c computes the bits that actually
cleared:

	uncongested |= ~(*src) & *dst;

include/uapi/linux/rds.h says a notification is queued when the ports that
are now uncongested overlap the mask.

With TCP, any bitmap from any peer in the namespace moves all of a monitoring
socket's rs_cong_mask bits to rs_cong_notify, even if the update only marks
another port congested. Doesn't the socket then get a false
RDS_CMSG_CONG_UPDATE and lose its outstanding monitor bits?

[Severity: Low]
This isn't a bug introduced by this patch, but should the reads of
rs_cong_notify also be done under rs_lock?

It is modified under the lock here, but rds_cong_map_updated() tests it after
the unlock, and rds_recvmsg() in net/rds/recv.c tests it without the lock.
rds_notify_cong() then takes an unlocked copy and clears the bits only after
delivering the control message:

	uint64_t notify = rs->rs_cong_notify;
	...
	err = put_cmsg(msghdr, SOL_RDS, RDS_CMSG_CONG_UPDATE,
			sizeof(notify), &notify);
	...
	spin_lock_irqsave(&rs->rs_lock, flags);
	rs->rs_cong_notify &= ~notify;

Can two threads in recvmsg() on the same socket both deliver the same
notification?

On 32-bit systems the unlocked 64-bit copy can also mix two updates, although
any missed bits stay pending for the next call.

> @@ -356,13 +399,17 @@ void rds_cong_remove_socket(struct rds_sock *rs)
>  
>  	/* update congestion map for now-closed port */
>  	spin_lock_irqsave(&rds_cong_lock, flags);

[Severity: Medium]
This is a pre-existing issue, but can the list removal at the top of
rds_cong_remove_socket() race with a concurrent enable of RDS_CONG_MONITOR on
the same socket?

rds_setsockopt() in net/rds/af_rds.c calls the rds_cong_monitor() option
handler without lock_sock(). The flag and the list membership are changed in
separate steps. Starting with monitoring enabled:

CPU1: setsockopt(RDS_CONG_MONITOR, 0)
  rs->rs_cong_monitor = 0
  sees 0, takes the disable branch

CPU2: setsockopt(RDS_CONG_MONITOR, 1)
  rs->rs_cong_monitor = 1
  rds_cong_add_socket()
    still on the list, so nothing is added

CPU1:
  rds_cong_remove_socket()
    list_del_init(&rs->rs_cong_list)

The socket ends up with rs_cong_monitor == 1 but is not on the
rds_cong_monitor list. rds_poll() then uses the monitor branch and never sees
a congestion notification until the option is set again.

The disable branch also writes rs_cong_mask and rs_cong_notify without
rs_lock, while rds_cong_wait() and rds_cong_map_updated() modify them under
that lock. Should the option handler be serialized?

> -	map = rds_cong_tree_walk(&rs->rs_bound_addr, NULL);
> +	map = rds_cong_tree_walk(sock_net(rds_rs_to_sk(rs)),
> +				 &rs->rs_bound_addr, NULL);
> +	if (map)
> +		refcount_inc(&map->m_refcount);
>  	spin_unlock_irqrestore(&rds_cong_lock, flags);
>  
>  	if (map && rds_cong_test_bit(map, rs->rs_bound_port)) {
>  		rds_cong_clear_bit(map, rs->rs_bound_port);
>  		rds_cong_queue_updates(map);
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but is it safe to clear the bit
when the socket isn't closing? rds_cong_remove_socket() is also reached from
a live socket:

setsockopt(RDS_CONG_MONITOR, 0)
  rds_cong_monitor()
    rds_cong_remove_socket()

If the socket is over its receive limit at that point, the port's bit is
cleared and the cleared map is sent to peers, but rs->rs_congested stays 1.
rds_recv_rcvbuf_delta() in net/rds/recv.c then won't set the bit again:

	if (!rs->rs_congested && now_congested) {

That lasts until the queue drains below half of rcvbuf and later exceeds the
limit again. Until then peers can keep sending to the full socket, and
rds_recv_incoming() applies no other receive-buffer limit before queueing the
message.

> +	rds_cong_put_map(map);
>  }
>  
>  int rds_cong_wait(struct rds_cong_map *map, __be16 port, int nonblock,

[Severity: Medium]
This is a pre-existing issue, but does RDS_CONG_MONITOR match its documented
interface? include/uapi/linux/rds.h says:

 * To install the congestion monitor bitmask, use RDS_CONG_MONITOR
 * with the 64bit mask.

The rds_cong_monitor() option handler in net/rds/af_rds.c calls
rds_set_bool_option(), which copies only an int and reduces it to a boolean:

	if (copy_from_sockptr(&value, optval, sizeof(int)))
		return -EFAULT;
	*optvar = !!value;

The mask used for notifications is built in rds_cong_wait() when a
nonblocking send hits congestion:

	rs->rs_cong_mask |= RDS_CONG_MONITOR_MASK(ntohs(port));

An application following the header can't select port groups this way. On a
little-endian system, wouldn't a mask with only bits 32-63 set be read as 0
and turn monitoring off?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug107.ce099c3dc12d3d25%40jaeyeong.cc
