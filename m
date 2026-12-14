Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260860;
	b=oHOWybGnxtbhubRXG/VZoBcWNb3+7ScFA/SJzfW/9eyj4lsj/6gWIYYavq92ZiONoM59
	 rEEAGl2l/W9aXOEOx1MVhNWookRTQ2DnqiMO6Pa78rmSk5lVRqGza5F+3723Gxnz/gKrs
	 oqBLLM0BGozd/XA9KdkpJ61ig4AjDvjYoSoiL6116pcI8/g52KO/B7Yu8+PXprQXi0BDV
	 wjDVvbTZKqu/iTtTp19VDZNFqklsno/uNtCoQtQ90C/RTMPhnyll2f2RWyWRHBJv35vBj
	 UExnVsDYkfWBeBnCEBHged03tSykx9hata+HizL3gBVRoHYo+SElBwV4Wpco1GU/75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260860;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cRtrioH4L3bnGlc9DAjt1kdqrrYG85Q7rENemacpc4M=;
	b=OD9ftIcmaRug9+/Ae4s/OUsBaMkd5+3TKNcrMKucWHbS1+fYNL5zAmQ0tWlEkBinuO0y
	 A7MVmD7rnA3l+3Vzik5H2CIkjpmBOixYfqXWLimnVTH6tvAh1UORhvFeOHAesRDeejxXs
	 bxGnvVhGhU7l+KyHEf5RjhfU2BEI2hGL9Y2l5nOVK8qzIzVXO+D8WnIvI3PfU6kxowUTW
	 fOLq4iJwXvNZ4mZYMkD6lUDqpjUIuBnl4POgkTSVSZbhCFCzVnnwGABIrz7NGyu8xD+O9
	 yLDERnsyTm95W4JS0WZcubbn9Q3Zn7kLGt8dETNw91MdhAsQOaIWxrR1ZNSXh4U0Jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKqUcNDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF404606A31D;
	Mon, 14 Dec 2026 15:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKqUcNDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A731F00936;
	Mon, 14 Dec 2026 15:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260860;
	bh=cRtrioH4L3bnGlc9DAjt1kdqrrYG85Q7rENemacpc4M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EKqUcNDUdAjwAG/wPohnK87zW5F3TmJnusT6NKisqBFU4rFCOMbrK6E4jBzUQfwBF
	 cYImpz/kbZtqRvGocq6HrAVz+Jc7AkiieCBGOXeuaj3+j8CzoyM6Sumx9Bllau/EI3
	 eaS22WJ52MeNvs9GgF9OuvnN7vcYoCBkXWJ1VfFH5SR9KTH0W6wNJvGPxXd9+NUxIp
	 Kj2pi8QzMDcNOwPUzbf1WnjxkFrNeuD62lvyE+Y4Q+mcVQItW3kWtLIGNEakJi936Z
	 9tS7qpwUvV9Die85aOKPIcuzGdJI2GkeNNYbe8+hJwcn4tZ/Q6ML3GlV9J5zC/aeCY
	 rtdNpCSSCGYCw==
Subject: Re: [PATCH net-next v2] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, horms@kernel.org, stefanha@redhat.com,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 15:07:39 +0000
Message-ID: <179726085922.3136.5968829622453539391@kernel.org>
In-Reply-To: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
References: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In vsockmon_newlink() (drivers/net/vsockmon.c:114), the new
  'CAP_NET_ADMIN in the initial user namespace' gate is a bare…
- [Medium] The commit message says 'The only behaviour change is for a
  vsockmon created from a non-initial user namespace' and that 'Root in…
- [Medium] The netns_immutable flag does not achieve its stated purpose,
  and the capable() check already covers the threat.

--

vsockmon: require CAP_NET_ADMIN in the initial user namespace

This patch adds a newlink callback to vsockmon. The callback requires
CAP_NET_ADMIN in the initial user namespace before it registers the
device. The patch also marks every vsockmon device netns_immutable, so it
cannot be moved to another network namespace after creation.

> The only behaviour change is for a vsockmon created from a non-initial
> user namespace, which now fails with an extack message. Root in the
> initial user namespace, including privileged containers that share it,
> is unaffected.

[Severity: Medium]
Is this accurate? vsockmon_setup() now sets dev->netns_immutable = true
on every vsockmon, including ones that root creates in init_net.
__dev_change_net_namespace() then rejects the move no matter who the
caller is:

net/core/dev.c:__dev_change_net_namespace() {
    ...
	/* Don't allow namespace local devices to be moved. */
	err = -EINVAL;
	if (dev->netns_immutable) {
		NL_SET_ERR_MSG(extack, "The interface netns is immutable");
		goto out;
	}
    ...
}

So root in the initial user namespace can no longer run something like
"ip link set vsockmon0 netns X", which worked before this patch. The
testing notes also say that moving the device now fails.

Userspace can see the change too. rtnl_fill_ifinfo() reports
IFLA_NETNS_IMMUTABLE, and that value goes from 0 to 1 for every
vsockmon.

The patch carries a Fixes: tag. Could the commit message also describe
this change for privileged users?

> diff --git a/drivers/net/vsockmon.c b/drivers/net/vsockmon.c
> index 53fb76d574c6e..d7d3754ac3e7a 100644
> --- a/drivers/net/vsockmon.c
> +++ b/drivers/net/vsockmon.c
> @@ -95,12 +95,37 @@ static void vsockmon_setup(struct net_device *dev)
>  
>  	dev->mtu = DEFAULT_MTU;
>  	dev->pcpu_stat_type = NETDEV_PCPU_STAT_LSTATS;
> +
> +	/* A tap may only see what its creator was allowed to see; do not
> +	 * let it be handed to another namespace after creation.
> +	 */
> +	dev->netns_immutable = true;

[Severity: Medium]
Does this flag stop a privileged creator from handing the tap to a less
privileged namespace? The commit message says the flag is there so "a
tap created by a privileged user cannot be moved into a less privileged
namespace afterwards". However, the creator can still pick the target
namespace when the device is created.

rtnl_newlink() resolves the target netns from IFLA_NET_NS_PID,
IFLA_NET_NS_FD or IFLA_TARGET_NETNSID. rtnl_newlink_create() then
allocates the device directly in that netns before it calls
ops->newlink:

rtnl_newlink()
  tgt_net = rtnl_link_get_net_capable(skb, sock_net(skb->sk), tb, CAP_NET_ADMIN);
  rtnl_newlink_create()
    dev = rtnl_create_link(tgt_net, ...);
    ops->newlink() -> vsockmon_newlink()

Nothing on that path checks netns_immutable, and vsockmon_newlink() does
not check dev_net(dev). Root in the initial user namespace can still run
"ip link add vsockmon0 netns <container> type vsockmon". Anyone with
namespace-local capabilities in that netns can then bring the tap up and
capture global-mode vsock traffic.

Moving a device out of a netns owned by init_user_ns already needs
CAP_NET_ADMIN over both the source and the target. So the flag does not
seem to stop any unprivileged actor either.

Should the flag be dropped? If placing a tap in a less privileged netns
is meant to be forbidden, could that be checked explicitly at creation
time, for example against dev_net(dev)->user_ns?

> +}
> +
> +static int vsockmon_newlink(struct net_device *dev,
> +			    struct rtnl_newlink_params *params,
> +			    struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	if (!capable(CAP_NET_ADMIN)) {

[Severity: Medium]
Is capable() enough here? It only checks the credentials of current,
which is the task writing the RTM_NEWLINK message. It does not check who
opened the netlink socket.

The other rtnetlink checks on this path, in rtnetlink_rcv_msg() and
rtnl_link_get_net_capable(), go through netlink_ns_capable(). That
checks both the opener and the sender:

net/netlink/af_netlink.c:__netlink_ns_capable() {
	return ((nsp->flags & NETLINK_SKB_DST) ||
		file_ns_capable(nsp->sk->sk_socket->file, user_ns, cap)) &&
		ns_capable(user_ns, cap);
}

Those checks are made against sock_net(sk)->user_ns, though. For a netns
the attacker owns, that is the attacker's own user namespace.

Suppose an unprivileged user creates a user namespace and a network
namespace, opens a NETLINK_ROUTE socket there, and passes the fd to a
privileged program as stdout or stderr. If that program writes
attacker-controlled bytes that form an RTM_NEWLINK kind=vsockmon message,
would every check pass?

  rtnetlink_rcv_msg(): netlink_net_capable() passes, because the opener
      has CAP_NET_ADMIN in its own userns and root has it in every
      descendant userns
  rtnl_link_get_net_capable(): returns the attacker's netns
  vsockmon_newlink(): capable() passes, because current is the
      privileged writer

The device would then be registered in the attacker's netns. The
attacker could bring it up (vsockmon_open()->vsock_add_tap()) and capture
global-mode vsock traffic through AF_PACKET.

This is the confused-deputy case that netlink_capable() was added to
close (CVE-2014-0181). Would netlink_capable(skb, CAP_NET_ADMIN) in
rtnetlink core work instead? That could be done through an rtnl_link_ops
flag, or by passing the skb or creds through rtnl_newlink_params.

Another option might be to also require
params->src_net->user_ns == &init_user_ns. The existing
netlink_net_capable() check would then already test the opener against
init_user_ns.

> +		NL_SET_ERR_MSG(extack,
> +			       "vsockmon requires CAP_NET_ADMIN in the initial user namespace");
> +		return -EPERM;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-vsockmon-init-cap-v2-1-82fcae488abe%40jamessawyer.co.uk
