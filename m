Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851690;
	b=R4/544+p+NxWLdFIfsEUX/dmro8jIl7EDGeyJrL9H8O1hw9vmUTAmsK5uRAr3ce6A5Ax
	 0aHka39gDh6vfWO5LB8dHcSE97SZgIm3Nke4xw5G3tQVC1F2V4YMsOuZET/bPs1af65vX
	 VRe1uX1fbQTDYO0Y6VXpdb73qLdvehSwmjm3NEitd/1QQxotVfU7wH/wUNClaSBubGB4F
	 xZE2pEAKHIpsaCJ81ST3BOstDAhAOhG8Zp8XoKklXiicsumfh4F+ESZ2/oSvRn77inqXP
	 F9KT7QKbHAc5sprlsHAHKoKEmyprnrvuph2RGbwOYEtIrA+9elk0rRbkR5ubMSeGf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851690;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uGguKYKCMUEzMQUMCiaefSoX4AzYA+OyK+1ZTeuw4V4=;
	b=qv0nv2s1qKkSBiopePJ163JS9NWMfNjMfaMfJFpQWflLAltaM97YXYflbdIRIJlcqaMC
	 9Qvg64MdN35uTC2c3x6Z0XPWtrGdRz1rutf2ldNt7ltNOLZDHlnrQpRCQpbsdWZJeYZfT
	 IYSgRXW+47wIucHlyqpVyXkYiRFqQ6cerCdUg4J4S6eFbBni5R1RH6CIXjVs6rjOuyyBI
	 RDUzS+YIdw/TMEIXt55GRk2X43TGqfwqpPc0ouTSlupQ801PUdiZuGW2/KyNirF3aP3OV
	 cm/azLt+lbZHmvI1HcVN0Griw9hWFa7uCSfhmwzi2xywXt8rP7Holvl23C2FmLTeyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="libk/Ebp";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DCEB606A339;
	Mon, 21 Dec 2026 11:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCEB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=libk/Ebp
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A9BECC9341; Mon, 21 Dec 2026 20:14:42 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851682;
	bh=uGguKYKCMUEzMQUMCiaefSoX4AzYA+OyK+1ZTeuw4V4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=libk/EbpUL0LBIMK5ZtwJbQBOWwWaV7QrbiJ+/tf34JKLT28fp8Bb6pMEeUROS2Sd
	 TKfaMxegenzxsmN5ppB/UGoXRL+eDWt1Le/HmlGj1dX0/nf/VnAbiwWvg/VHgiTmt0
	 ZCF7hnaMvcu+iCBT+mj67YyA0z085QMLQEoUtUWBUaoeCZeZItmvZmnmvgFbw09XXi
	 uqqIkiOS37rkU+UhOZKKh3h1PFYMM1rjoBef3M2LEXtL6JuUKmwy/HMvF6bY000L5N
	 fKmvHMLTdvzV9OocF9LVp9qaG2J7m5YXmbzkLTPcbH+R7tFihye9MqC4leufZYfF6K
	 PhLEvuXuniQ+Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 01/10] net: account for ingress-resolved virtio net hdr state
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-01.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260775@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.1.zakinko@snowrabbit.org>
	<sashiko-outbox-260775@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 10:19:21 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should this double free fix in vector_legacy_rx() be split into a
> standalone patch with a Fixes: tag for 49da7e64f33e ("High Performance UML
> Vector Network Driver"), or at least documented in the commit message?

Thanks. Yes, it should; I only mentioned it in the cover letter. The
tag would be a different one, though. On net 6902a2bb708c git blame
puts the second dev_kfree_skb_irq() in 7ea2308ccebc ("um: vector:
Possible underflow and races fixes"), which put it where
vp->estats.rx_encaps_errors++ had been.

For v12 I had read this one and not run um. This time I ran it: a UML
kernel with a GRE vector device in legacy receive mode (vec=0), and five
GRE frames sent to it with a protocol other than the 0x6558 it expects,
so that gre_verify_header() fails. On net 6902a2bb708c the first frame
gives "refcount_t: underflow; use-after-free." from
refcount_warn_saturate(), and each of the five a WARNING from the
WARN_ON() in net_tx_action(). With v13 there are no warnings and
rx_dropped is 5.

In v14 it is a patch of its own in front of this one, with that Fixes
tag.

> [Severity: Medium]
> Does reading *per_cpu_ptr(tun->rx_csum_sw, cpu) without READ_ONCE() or
> u64_stats_sync create a data race with concurrent receive-path updates?

It does. With KCSAN, three writers on a multi-queue tap and a loop
reading the statistic, 30 seconds gave 10 reports of a data race in
tun_get_ethtool_stats(). The values themselves were fine on 64 bit:
6926600 frames written, the same number read at the end, and no read
went backwards.

> In addition, because rx_csum_sw is an unsigned long, each per-CPU slot
> wraps at 2^32 on 32-bit architectures, causing the exported 64-bit counter
> to jump backwards by 2^32.

That too. With a test-only change that starts the count of one CPU at
0xfffffffe, four frames gave 4294967295, 0, 1, 2 on i386 under qemu,
and 4294967295, 4294967296, 4294967297, 4294967298 on arm64.

For v14 the count is a u64_stats_t with a u64_stats_sync per CPU, the
way veth and virtio_net keep their per-queue counters. With that the
same KCSAN run gives no report for tun_get_ethtool_stats(), and the
i386 run goes from 4294967295 to 4294967296.

Showta
