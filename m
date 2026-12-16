Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456205;
	b=Ix0h5HE3gK1boWi6fRDskk1bqOuD+NkB/qESKRdLqDU4e/u0GZjcgxs20A/FzEh6cVW0
	 XhnCJs2TdvVWEtNivAnLePUJfNP1SSznSwAOSC4cr/4Agd5AIJYYlLN5TE7uFrDpFRxNQ
	 dM1jWmRa7h3fnLxmj8uGfbzen+RSs8DxIuKbAM7JYfJRkrk05hNN6sjC/FirEkC5QfoOe
	 Dddqq4BcPDIK3j6fro0k0tzG+yOvoQ1QyJ/I0SCqKIguIfe4lfwAdbtZXcjIlxfajd+Lr
	 hja7ENyR8F/FRHCoTyqwvaSvJRi5C6Lgranr/sRRhL0yos2YojoDrMXR8lq6S/sADPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456205;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZBJSOUgf9y6CASOPSE6IrRUcdwWaNqK8dYFCV2VcYME=;
	b=DPeIOJTVmM1Q54ho9AHvAgb9ctfrukrSVL28waFJn7oJnqI1yZ8QiTY468iLPW1me2AV
	 V8/wWN7ikRoBc/p9WO5i0vnPWpi49gOmwd4fGOC8VJ1T80LUyptjgnrNjNUruE999peBN
	 e0q3aY1iA1fLqog2RgljKrpN3U7+Ht0AHFtA6vPiZprqq24LV4P43VXKBr08c1m8NcUCf
	 nCmWrfIADi0mod/Ft/CykXxyjfCBY7iT0IzVHOOoFDmQ3MSaD5ByVKtQNpcxJDQHo4Zl3
	 Htbgzcn+TkUlK22TUskj08D63faSpOLprvc6ZV5tyPG/J4KAbLQjQw0Oxbyv7cHLcAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyaAmEJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2CC606A321;
	Wed, 16 Dec 2026 21:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyaAmEJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F681F00936;
	Wed, 16 Dec 2026 21:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456204;
	bh=ZBJSOUgf9y6CASOPSE6IrRUcdwWaNqK8dYFCV2VcYME=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dyaAmEJDsXSTDip0820yhQB3HYxsi3uBQ1ujtZI7a4rekDsmxZCZPgKL+lZJIyjxs
	 o0s2sMxQE3WiJnKOGYF+4XdfGF2iEx0kZvB/w/8T6Tbw+ClrbXCx+9UWwPNaINlJL2
	 vkR0LKT9hx6hZoGtKMl43sZbVC+o1ynypt3+rvTdJEC65dhZ8M2rj+zVuOk9BcyfMD
	 3tQsWtW1WtkskfUZTLIuNjWP8JCjZxWhEfc+dGhi9I1I8TfqrOV2i3PolaIhe2sICK
	 ZICYpazs9zno9DgYRF0TRhNaOqpwfs2deG3LRsACuCBZiIzM7nTFtOy3K1GeMvbicO
	 SaZrcojci196g==
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
From: netdev-bot+sashiko@kernel.org
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, stefanha@redhat.com, mst@redhat.com,
 jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 shuah@kernel.org, rdunlap@infradead.org, donald.hunter@gmail.com,
 edumazet@kernel.org, georgezhang@vmware.com, acking@vmware.com,
 dtor@vmware.com, willemb@google.com, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com,
 bobbyeshleman@gmail.com
Date: Wed, 16 Dec 2026 21:23:23 +0000
Message-ID: <179745620302.3136.16837259850928421689@kernel.org>
In-Reply-To: <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vsock: vsock_g2h_reset_unreachable_sk() TCP_CLOSE races with
  vsock_connect()

--

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -742,7 +837,240 @@ bool vsock_find_cid(unsigned int cid)
>  
>  	return false;
>  }
> -EXPORT_SYMBOL_GPL(vsock_find_cid);
> +EXPORT_SYMBOL_GPL(__vsock_find_cid);
> +
> +static bool vsock_find_cid(struct net *net, unsigned int cid)
> +{
> +	bool found;
> +
> +	mutex_lock(&vsock_register_mutex);
> +	found = __vsock_find_cid(net, cid);
> +	mutex_unlock(&vsock_register_mutex);
> +
> +	return found;
> +}
> +
> +/* Return the namespace the g2h device is assigned to, with a reference held.
> + *
> + * The assignment itself holds a reference, so the namespace cannot be going
> + * away here and this never fails.
> + */
> +struct net *vsock_g2h_net_get(netns_tracker *tracker)
> +{
> +	struct net *net;
> +
> +	rcu_read_lock();
> +	net = rcu_dereference(vsock_g2h_net);
> +	get_net_track(net, tracker, GFP_ATOMIC);
> +	rcu_read_unlock();
> +
> +	return net;
> +}
> +EXPORT_SYMBOL_GPL(vsock_g2h_net_get);
> +
> +/* True if @net is still the namespace the device is assigned to. Cheap enough
> + * to call per packet on the RX path.
> + */
> +bool vsock_g2h_net_eq(const struct net *net)
> +{
> +	return rcu_access_pointer(vsock_g2h_net) == net;
> +}
> +EXPORT_SYMBOL_GPL(vsock_g2h_net_eq);
> +
> +bool vsock_g2h_net_reachable(struct net *net)
> +{
> +	bool reachable;
> +
> +	rcu_read_lock();
> +	reachable = vsock_net_check_mode(net, rcu_dereference(vsock_g2h_net));
> +	rcu_read_unlock();
> +
> +	return reachable;
> +}
> +EXPORT_SYMBOL_GPL(vsock_g2h_net_reachable);
> +
> +static bool vsock_g2h_reachable_sk(struct vsock_sock *vsk)
> +{
> +	if (!vsock_net_assignable(vsk->transport))
> +		return true;
> +
> +	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
> +}
> +
> +/* Move @vsk to TCP_ESTABLISHED and into the connected table, unless the device
> + * has moved to a namespace @vsk cannot reach. Returns false without doing
> + * either in that case.
> + *
> + * The reset sweep walks the same table under the same lock, so an assign
> + * cannot land between the check and the insert: either the sweep finds @vsk
> + * and resets it, or @vsk is never added.
> + */
> +bool vsock_maybe_set_connected(struct vsock_sock *vsk)
> +{
> +	struct list_head *list;
> +	bool reachable;
> +
> +	list = vsock_connected_sockets(&vsk->remote_addr, &vsk->local_addr);
> +
> +	spin_lock_bh(&vsock_table_lock);
> +	reachable = vsock_g2h_reachable_sk(vsk);
> +	if (reachable) {
> +		sk_vsock(vsk)->sk_state = TCP_ESTABLISHED;
> +		__vsock_insert_connected(list, vsk);
> +	}
> +	spin_unlock_bh(&vsock_table_lock);
> +
> +	return reachable;
> +}
> +EXPORT_SYMBOL_GPL(vsock_maybe_set_connected);
> +
> +/* Reset @sk if it can no longer reach the g2h device, as an unplug of the
> + * device does (see virtio_vsock_reset_sock()).
> + */
> +static void vsock_g2h_reset_unreachable_sk(struct sock *sk)
> +{
> +	if (sk->sk_state == TCP_CLOSE || vsock_g2h_reachable_sk(vsock_sk(sk)))
> +		return;
> +
> +	sk->sk_state = TCP_CLOSE;
> +	sk->sk_err = ECONNRESET;
> +	sk_error_report(sk);
> +}
> +
> +/* Point the g2h device at @net, taking the reference that keeps @net alive,
> + * and return the namespace it leaves behind.
> + */
> +static struct net *vsock_g2h_net_swap(struct net *net, netns_tracker *old)
> +{
> +	lockdep_assert_held(&vsock_register_mutex);
> +
> +	*old = vsock_g2h_net_tracker;
> +	get_net_track(net, &vsock_g2h_net_tracker, GFP_KERNEL);
> +
> +	return rcu_replace_pointer(vsock_g2h_net, net,
> +				   lockdep_is_held(&vsock_register_mutex));
> +}
> +
> +/* Drop the namespace the device just left, once the readers that may still
> + * see it in vsock_g2h_net_get() are gone. Runs without the mutex held.
> + */
> +static void vsock_g2h_net_release(struct net *old, netns_tracker *tracker)
> +{
> +	synchronize_rcu();
> +	put_net_track(old, tracker);
> +}
> +
> +/* Report @g2h as an nsid relative to the caller. With @hide_unreachable, a
> + * caller that cannot reach @g2h is told NETNSA_NSID_NOT_ASSIGNED instead.
> + */
> +static int vsock_nl_dev_netns_fill(struct sk_buff *msg, struct genl_info *info,
> +				   struct net *g2h, bool hide_unreachable)
> +{
> +	struct net *net = genl_info_net(info);
> +	bool equal;
> +	void *hdr;
> +	s32 id;
> +
> +	lockdep_assert_held(&vsock_register_mutex);
> +
> +	equal = net_eq(net, g2h);
> +	if (!equal) {
> +		if (hide_unreachable && vsock_net_assignable(transport_g2h) &&
> +		    !vsock_net_check_mode(net, g2h))
> +			id = NETNSA_NSID_NOT_ASSIGNED;
> +		else
> +			id = peernet2id_alloc(net, g2h, GFP_KERNEL);
> +	}
> +
> +	hdr = genlmsg_iput(msg, info);
> +	if (!hdr)
> +		return -EMSGSIZE;
> +
> +	if (!equal && nla_put_s32(msg, VSOCK_A_NETNS_ID, id)) {
> +		genlmsg_cancel(msg, hdr);
> +		return -EMSGSIZE;
> +	}
> +
> +	genlmsg_end(msg, hdr);
> +
> +	return 0;
> +}
> +
> +/* Move the g2h device to @net, which keeps @net alive until the device leaves
> + * again. Returns -ENODEV if no g2h transport is loaded, -EOPNOTSUPP if the
> + * loaded one cannot be moved, and -EADDRINUSE if a guest in @net already uses
> + * the device's CID.
> + */
> +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> +				struct genl_info *info)
> +{
> +	struct netlink_ext_ack *extack = info->extack;
> +	netns_tracker old_tracker;
> +	struct net *old;
> +	int ret;
> +
> +	mutex_lock(&vsock_register_mutex);
> +
> +	ret = -ENODEV;
> +	if (!transport_g2h) {
> +		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
> +		goto unlock;
> +	}
> +
> +	ret = -EOPNOTSUPP;
> +	if (!vsock_net_assignable(transport_g2h)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded guest-to-host transport does not support namespace assignment");
> +		goto unlock;
> +	}
> +
> +	if (transport_h2g && !transport_h2g->has_remote_cid) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded host-to-guest transport cannot check the device's CID");
> +		goto unlock;
> +	}
> +
> +	ret = -EADDRINUSE;
> +	if (transport_h2g &&
> +	    transport_h2g->has_remote_cid(net,
> +					  transport_g2h->get_local_cid())) {
> +		NL_SET_ERR_MSG(extack,
> +			       "a guest in the target namespace already uses the device's CID");
> +		goto unlock;
> +	}
> +
> +	/* The caller picked @net, so tell it where the device went even if it
> +	 * cannot reach it there.
> +	 */
> +	ret = vsock_nl_dev_netns_fill(msg, info, net, false);
> +	if (ret)
> +		goto unlock;
> +
> +	ret = genlmsg_reply(msg, info);
> +	msg = NULL;
> +	if (ret)
> +		goto unlock;
> +
> +	old = vsock_g2h_net_swap(net, &old_tracker);
> +
> +	/* See vsock_maybe_set_connected() comment about synchronizing with
> +	 * connecting sockets.
> +	 */
> +	vsock_for_each_connected_socket(transport_g2h,
> +					vsock_g2h_reset_unreachable_sk);
> +
> +	mutex_unlock(&vsock_register_mutex);
> +
> +	vsock_g2h_net_release(old, &old_tracker);
> +
> +	return 0;
> +
> +unlock:
> +	mutex_unlock(&vsock_register_mutex);
> +	nlmsg_free(msg);
> +
> +	return ret;
> +}
>  
>  static struct sock *vsock_dequeue_accept(struct sock *listener)
>  {

[Severity: Medium]
Can this race with a connect() that is just completing?

virtio_transport_recv_connecting() calls vsock_maybe_set_connected(),
which moves the socket to TCP_ESTABLISHED and links it into
vsock_connected_table. It then sets sock->state to SS_CONNECTED and
wakes the sleeper in vsock_connect(). Suppose an assign runs before
vsock_connect() looks at sk_state again. Then
vsock_g2h_reset_unreachable_sk() overwrites sk_state with TCP_CLOSE and
sets sk_err. It does this without lock_sock(), so it can also land
after vsock_connect() has retaken the lock.

vsock_connect() then fails its TCP_ESTABLISHED/TCP_CLOSING check. It
leaves through sock_error() (or the signal/timeout branch) and sets
sock->state back to SS_UNCONNECTED. The socket is still linked in
vsock_connected_table and still has vsk->transport set, so userspace can
connect() it again:

- with the same G2H transport, vsock_assign_transport() returns early
  without calling ->release(). remote_addr is rewritten while the
  socket is hashed, and __vsock_insert_connected() does a second
  list_add() of vsk->connected_table. That corrupts the table and leaks
  the sock_hold() reference.

- with a different transport, ->release() and ->destruct() free
  vsk->trans while TX skbs queued after the connection was established
  are still in flight. virtio_transport_consume_skb_sent() then
  dereferences the freed or NULL vsk->trans.

The signal/timeout branch also calls vsock_transport_cancel_pkt(). That
may now purge OP_RW data rather than the OP_REQUEST it expects. The
SS_UNCONNECTED state also lets listen() run on a socket that is still in
the connected table.

This needs CAP_NET_ADMIN in init_user_ns and a narrow window, but the
end result is list corruption or a use-after-free. The changelog says
vsock_connect_close() was split into its own patch to stop exactly this
sock->state reset, but I can't find it in this series or the base tree.
Is it meant to be a prerequisite? If not, should vsock_connect() treat a
socket that already reached SS_CONNECTED as established, instead of
handling the ECONNRESET as a failed connect?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-vsock-guest-ns-v9-0-6b4dce2b822a%40meta.com
