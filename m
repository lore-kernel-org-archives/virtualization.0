Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167666;
	b=5AHeq8LJzuVqtfWvU5jKP821fYZOk1aNEkmAjUuxLNyllpYn6bjpp4tfzQTtQs2ySUnK
	 7LhqhoQ3Qj+aGQ78H5v8GJnloM2ng1ueme5PSwqCP7hEXFqTqg5p+wnHWzt27sRCFE3tu
	 LNd909f4VICbugVmA5fw1GVoVYmBEdaI2FEbeD0q+Zex7F3fX9N7fT7CidflKz3Y4ec5U
	 Y+NCMgnEEqxlCHncqy1nOGv6AjmQIxiRVKY9jz1EXHvK1XApCU+iSke9VB8sLN0hzCCpR
	 RbClO1OS/GNAKQRHIey2MK/N9qrKadNhOBV8QoU29G3uAz6iUidy8nczDVxk1Zu3+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167666;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=enTjg8rRNBI2qPkgU7pSN1EkV++svTKuKAuawEjg08c=;
	b=BNLX/2TUSNu0Mt1Ma31ttGYdUBo7Jv4TjvneqEM3pzvGvXR/MjaHJCPDoCbp658iN/14
	 RgOmT7agc8D4H1hreZJBvBje64yiI+qKN1H50NfOw5l9vtr0FjQhMxS6K/IqSAzJn+xHc
	 qbLGJNn3UgayONMgESqXSIKzfNX3pGPf5345+Qda0/1hNCehabLHF38ZDGyZtb+c0QK5y
	 hKzH2TtAajLe7yiFkbAyke2AmS1/ZlsCZIBpXHdQfFH4Xb1DQxPzaCevIBnxVYZzuHzsL
	 J5kLKQGb1w8qd3fIEQTPADGrEwkiBgcCGirlj3nBPs9pFNR9USeIgjQhnUaEIYrQ+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+aivRcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513B0606A31D;
	Sun, 13 Dec 2026 13:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+aivRcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE921F00936;
	Sun, 13 Dec 2026 13:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797167666;
	bh=enTjg8rRNBI2qPkgU7pSN1EkV++svTKuKAuawEjg08c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E+aivRcDa7vOUEWGBQAbnsY6veqWVbEmejdXIcdXsMwBVqUEZ9lPiMzmiepMAUOWY
	 Lxzc+hR3RFVbPT94Z/+rWc7BQ3JZ8kjXGqKeIabEDdvCJjf4XtqhXk81PxordiY8dN
	 PWmeOFKc1Qf78W7xZS+/FdKVeFAgfpSBu5ohBNX/BGWe+38Xp4m6dM5Ewc63TqjPpV
	 Bsm/TsNpWjo+MKTbJqnbijtSexRqKfj5RPO0yMi5i26WgFPLYu31eYD7uqGPZ3L45R
	 YY5ksa/SdArFMXzgDRdHYI18R9NMy9P4/tmgr59gOMLYMb9G2Jcfu6G5a1NJzALDtK
	 VnnRxxPla3gDg==
Subject: Re: [PATCH net-next] vsockmon: require CAP_NET_ADMIN in the initial
 user namespace
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, horms@kernel.org, stefanha@redhat.com,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 13:14:24 +0000
Message-ID: <179716766483.3136.16527577681491845980@kernel.org>
In-Reply-To: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk>
References: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "The only behaviour change is for a
  vsockmon created from a non-initial user namespace".
- [Medium] vsockmon_newlink() calls capable(CAP_NET_ADMIN)
  unconditionally, so it also refuses vsockmon creation from a non-…
- [Medium] The new check in vsockmon_newlink() uses
  capable(CAP_NET_ADMIN), which only checks the credentials of current,…
- [Low] The patch has no Signed-off-by from its author/submitter (James
  Sawyer); the trailer block ends with the Fixes: tag.

--

vsockmon: require CAP_NET_ADMIN in the initial user namespace

This patch adds a newlink callback to vsockmon. The callback requires
CAP_NET_ADMIN in the initial user namespace (via capable()) before it
registers the device, and vsockmon_setup() now marks every vsockmon
netns-immutable. The aim is to stop an unprivileged user from capturing
vsock traffic through a vsockmon created inside their own user namespace.

> Fixes: 0b2e66448ba2 ("VSOCK: Add vsockmon device")

[Severity: Low]
The trailer block ends at this Fixes: tag. There is no Signed-off-by
from the author.

Documentation/process/coding-assistants.rst has the AI agent leave out
Signed-off-by. It also requires the human submitter to add their own
Signed-off-by to certify the DCO before submitting.

Could a Signed-off-by be added? Without one, the patch can't be applied
under submitting-patches.rst.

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
The commit message says:

    The only behaviour change is for a vsockmon created from a non-initial
    user namespace, which now fails with an extack message. Root in the
    initial user namespace, including privileged containers that share it,
    is unaffected.

Is that accurate? This line sets netns_immutable on every vsockmon,
including those created by root in the initial user namespace.

__dev_change_net_namespace() rejects moving such a device whatever the
caller's privilege:

net/core/dev.c:__dev_change_net_namespace() {
    ...
	err = -EINVAL;
	if (dev->netns_immutable) {
		NL_SET_ERR_MSG(extack, "The interface netns is immutable");
		goto out;
	}
    ...
}

So a sequence that used to work for a fully privileged admin now fails
with -EINVAL:

    ip link add vsockmon0 type vsockmon
    ip link set vsockmon0 netns X

IFLA_NETNS_IMMUTABLE also starts reporting 1 for these devices. The
reviewer notes say the move failed in testing, but the commit body does
not mention it.

Separately, does netns_immutable enforce "cannot be moved into a less
privileged namespace afterwards"? A privileged user can still create the
vsockmon directly in any target netns with IFLA_NET_NS_FD or
IFLA_NET_NS_PID:

rtnl_newlink_create()
    rtnl_create_link(tgt_net, ...)
    ops->newlink() -> vsockmon_newlink()

vsockmon_newlink() never looks at the target netns. An unprivileged user
couldn't move a device out of init_net anyway, so the flag appears to
block only moves made by privileged users.

> +}
> +
> +static int vsockmon_newlink(struct net_device *dev,
> +			    struct rtnl_newlink_params *params,
> +			    struct netlink_ext_ack *extack)
> +{
> +	/* vsock taps receive packets from every network namespace that can
> +	 * reach the sender, and on kernels or configurations without vsock
> +	 * namespace isolation that is all of them. Namespace-local
> +	 * CAP_NET_ADMIN, which any user gets from a user namespace, must
> +	 * not be enough to watch other namespaces' traffic.
> +	 */
> +	if (!capable(CAP_NET_ADMIN)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "vsockmon requires CAP_NET_ADMIN in the initial user namespace");
> +		return -EPERM;
> +	}

[Severity: Medium]
Should this check depend on the vsock mode of dev_net(dev)?

As written, vsockmon_newlink() refuses creation from a non-initial user
namespace even when the target netns is in vsock local mode. The commit
message itself says 2388bb763e32 already protects local-mode namespaces.

__vsock_deliver_tap() only delivers to a tap that passes the mode check:

net/vmw_vsock/af_vsock_tap.c:__vsock_deliver_tap() {
    ...
	list_for_each_entry_rcu(tmp, &vsock_tap_all, list) {
		if (!vsock_net_check_mode(dev_net(tmp->dev), net))
			continue;
    ...
}

vsock_net_check_mode() allows delivery across namespaces only when both
are in global mode:

include/net/af_vsock.h:vsock_net_check_mode() {
    ...
	if (net_eq(ns0, ns1))
		return true;
    ...
	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
}

The header comment in af_vsock.c says a netns's mode is fixed at creation,
and a local namespace can't set child_ns_mode to global. A vsockmon in a
local-mode netns therefore only sees that netns's own traffic.

With this patch, suppose the init_net admin sets child_ns_mode=local. An
unprivileged user then runs "unshare -Urn" followed by "ip link add type
vsockmon", and vsockmon_newlink() returns -EPERM.

The mode can't change and the device is now netns-immutable. Would it be
enough to require capable() only when vsock_net_mode(dev_net(dev)) ==
VSOCK_NET_MODE_GLOBAL? That would close the hole and still allow
vsockmon in local-mode namespaces.

[Severity: Medium]
Does capable() here cover whoever opened the rtnetlink socket?

capable() checks only the credentials of current, which is the task
writing the RTM_NEWLINK message. On this path, the only check on the
socket opener is in rtnetlink_rcv_msg():

net/core/rtnetlink.c:rtnetlink_rcv_msg() {
    ...
	if (kind != RTNL_KIND_GET && !netlink_net_capable(skb, CAP_NET_ADMIN))
		return -EPERM;
    ...
}

That checks the opener against the user namespace that owns the socket's
netns. A user who created their own user namespace passes it.

Here is one possible sequence:

1. An unprivileged user runs "unshare -Urn" and opens a NETLINK_ROUTE
   socket in the new netns.

2. They pass the fd to a process with init-userns CAP_NET_ADMIN, for
   example via SCM_RIGHTS or as the stdout or stderr of a setuid program.

3. That process writes an attacker-controlled RTM_NEWLINK kind=vsockmon
   message to the fd.

Both checks pass, and register_netdevice() creates the vsockmon directly
in the attacker's netns. netns_immutable doesn't help, because the device
is never moved.

The rtnetlink core uses netlink_net_capable() and netlink_ns_capable()
with the skb for its own checks, so that both the opener and the writer
are covered (the CVE-2014-0181 fix).

struct rtnl_newlink_params doesn't carry the skb, so the driver can't
call netlink_capable() itself. Would this need a check in the core
instead? For example, rtnl_newlink() could test an rtnl_link_ops flag
and call netlink_capable(skb, CAP_NET_ADMIN).

macvlan_common_newlink() already uses capable() this way for
bc_queue_len, so there is precedent. This sequence also needs a
privileged process that will write attacker-supplied data to an
attacker-supplied fd. Still, the stated goal of this patch is that only
init-userns CAP_NET_ADMIN can create a tap.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-vsockmon-init-cap-v1-1-42571eebe844%40jamessawyer.co.uk
