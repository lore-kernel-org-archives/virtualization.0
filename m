Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213292;
	b=knVwoprlZAjiuvz5VzUvOL0tLyjbdRrsAbWq+JT7uuyny4jmkgEVK/W6j55kZUiaVh4U
	 I1bf8nJZBYK91kbXNnPJ790YrSYEANW5LvcFjjlE8mg28tNHjYce8Zugfs4kknQI6CKsi
	 5DEGVLkOzhFsWq/qApfr3758UDlxeZA4PirvQsvfE8b831Gs8kkb0A1ZtCC9XklzIlyvm
	 XWs2gdC0cZlAxhEGrCA4urhvP/UPpPqtsAqrV1DrHBNxzejaRk99wV1JChmb+a2wLfcs6
	 MCCtw4JiSLsCJenKMAt3OZpHhhDhNCqG+z+9cQpbBEWZWJnK8cjB5IXPE2l6gn+k62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213292;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=HMDd+b4MNwixjSV8sM0tDhaYIVJFltXU6e02+OW6eD8=;
	b=5bTJQ6rqDjdxoI9gTTNEDKzawlDuhB4szABP/MMCKqzrGjZIZpS7yAaqDj7nDgeXFc5K
	 bvK1VQ9qmobwjxlLm6JKP5mqewk25MRczv0TURtMTfw231/pTrOJvmVaPcRNzNUjiB2cN
	 XwvMTo/ar18NgwSUvFvJmhxf1MyTpDETqOKutkeVEH9UXtD2KTUwL+s+0GUyFIgSqdz2t
	 DsmRwvJKgkny1a7GI0kYjIvkfcZ2jH881Md7ltXYNSeYy5gaXHy3U6sUAPxfavyn6Yc2r
	 ZwUnXbRPDvCBMLttyreTO6x2kfo8gHf5dsgWyQwYgKFMm5rDBtAlMqMeU8JBG8gx6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vJLmTZwT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Fh3k/tc";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vJLmTZwT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Fh3k/tc";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A755A606A33A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 12:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A755A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vJLmTZwT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Fh3k/tc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vJLmTZwT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Fh3k/tc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BF2B32227E;
	Wed,  2 Dec 2026 12:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796213289; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HMDd+b4MNwixjSV8sM0tDhaYIVJFltXU6e02+OW6eD8=;
	b=vJLmTZwTc4TrQw7gnq3PyJNmGCdVkKHLDy6YNHQVNACEVeaXO278tE3kSiVotEFmHKpV3i
	kPlVzSU+gy+G13WyUXt/jjY4SZ2lLk1NCLDMboiVOznWIgrMx6U+vaPTTmNZnQLjXy4Cam
	O+uVh3zjmIiVyHSGXmBgSYHLsNulobo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796213289;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HMDd+b4MNwixjSV8sM0tDhaYIVJFltXU6e02+OW6eD8=;
	b=/Fh3k/tcqDpn/ce8SlMYg0zIKeEH+zvbL7FREoaE68EQzBwt3ODEbf53rjQHd/srihoapu
	fUXFhymt5yy44ZAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796213289; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HMDd+b4MNwixjSV8sM0tDhaYIVJFltXU6e02+OW6eD8=;
	b=vJLmTZwTc4TrQw7gnq3PyJNmGCdVkKHLDy6YNHQVNACEVeaXO278tE3kSiVotEFmHKpV3i
	kPlVzSU+gy+G13WyUXt/jjY4SZ2lLk1NCLDMboiVOznWIgrMx6U+vaPTTmNZnQLjXy4Cam
	O+uVh3zjmIiVyHSGXmBgSYHLsNulobo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796213289;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HMDd+b4MNwixjSV8sM0tDhaYIVJFltXU6e02+OW6eD8=;
	b=/Fh3k/tcqDpn/ce8SlMYg0zIKeEH+zvbL7FREoaE68EQzBwt3ODEbf53rjQHd/srihoapu
	fUXFhymt5yy44ZAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4E80D1348F;
	Wed,  2 Dec 2026 12:08:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id pC5HCSkKEGuSUAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 12:08:09 +0000
Date: Wed, 02 Dec 2026 13:08:08 +0100
Message-ID: <871p7zyjfb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: mynameisjune111@gmail.com
Cc: linux-sound@vger.kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
In-Reply-To: <20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com>
	<20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Fri, 13 Nov 2026 10:21:28 +0100,
Joonho Lee via B4 Relay wrote:
> 
> From: Joonho Lee <mynameisjune111@gmail.com>
> 
> A linked prepare can finish one member before another member's driver
> prepare or reset fails. Drivers that admit transfers after their own
> prepare callback can then accept an ACK while the group action is still
> incomplete.
> 
> Add an optional prepare_complete callback. After all sleeping prepare
> and reset actions have succeeded, take the group and member PCM locks,
> publish every PREPARED state, and notify opted-in drivers before
> releasing those locks. Keep the buffer locks and access gates held
> throughout the operation. A concurrent DROP observes the group before or
> after this commit point.
> 
> On a driver error, notify only the attempted prefix, including the
> failing member. On any revoked prepare, opted-in members in the affected
> prefix or group return to SETUP. Preserve DISCONNECTED members and keep
> SUSPENDED members suspended, but set both saved suspended-state fields
> to SETUP so a later prepare can recover. Leave unreached members
> untouched after a driver error. Preflight failures have no completion
> callback. A successful driver action canceled by a terminal state
> returns -ESTRPIPE or -EBADFD, respectively. A driver error keeps its
> original return value. DISCONNECTED takes precedence when a linked group
> contains both terminal states.
> 
> Do not generate a stop-timer event while closing prepare admission.
> Ordinary legacy drivers keep their existing successful preparation and
> pointer rebasing. The new callback runs with the group and member locks
> held and must neither sleep nor acquire another PCM stream lock.
> 
> Assisted-by: LLM
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

Hmm, this can't be applied any longer, and I doubt whether we really
need such a complex mechanism.  

If an application opens two streams and manipulate manually without
linking, the same problem can be seen, no?

I'd really like to avoid adding more complexity there.


thanks,

Takashi
