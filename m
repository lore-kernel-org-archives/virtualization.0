Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083819;
	b=YFn75k+5RVDi5WSmb/1RqQVI2OcxWVtdwZK0faT1VXBQGzCBN/y08Zjv67qRvwb49+Ed
	 oERMMga87xHEsoqsPeIUr3bCzjoeUxyG4d5R1zkPg1jUaQm8YukouGW7no0E1IuUfUWQO
	 mw0b71laKltrnq8mlMIKqO6qfpfYjy91ZIE0Nj81ArMGy0oeEhH0FFYYXLL2nRAfvHcC2
	 6KLCZFSTOj0gqoQtZzfjROoy7P5xHkMrD7BxrLjsoee7kiIFatp/PYNLcMfGwvxHeenqm
	 0vNgJ9YQ+ZWSqC5g+VsOuTk4xifT7BwFTf6KmycQXGBaDGvYpcOoUD5OCUDE8TRzHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083819;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=BuFYTpwX6tzSMy3Rmili8jdMOs90U8pjPI/GfqN4mQE=;
	b=xXuy6T8AkNsvLayV6Dm8HBISIlFMX8RqdywzkiqJ4UEHCIJ9l2mYRAaWN0eRljV5yi4t
	 9hA8ouId6ia417VXtZsFhXUiOv32o+KP6DaZPqtZ1pvu38uQgl6MSuoPHtoJLvYKkIAIh
	 uMYaTQ1tSjJy/MHl5tpuP5TRCvF1FkwJx1sDe4Cv6QgeecJgwZFI8wfzAXfjKK6xNvETG
	 cR8Z8mjCbwM+P/H14ngbjhaiY1ABjL2VbYEHEHFf9q6mlDsW2GgQug1UgeiTEC5nc9Ai6
	 RK4TJ7yvAwIfda3DwK2mlf4mKihzYCWHQrs4IuNBtCs9v/G5C0Auc1cO7OwZ5zIWhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hskEmuJk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RCc276z0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hskEmuJk;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RCc276z0;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B4C606A31D
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 13:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hskEmuJk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RCc276z0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hskEmuJk;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RCc276z0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 531FF21FBA;
	Sat, 12 Dec 2026 13:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797083816; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BuFYTpwX6tzSMy3Rmili8jdMOs90U8pjPI/GfqN4mQE=;
	b=hskEmuJkVmxD1IgauDPrNI1llCzAEh4Ueol+MR3dJabkZv4Xp8nyi81jjTlzw5n/gm4A0G
	7zQsyXUuOIRbgAlK+qqwrisPm1deBfgAba3UjwPAYiew4N7bEV28Md7bnf0yQ4H1erfLfQ
	ebmZbqPmJLPU5IiXPcPDR3qjnpivQxs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797083816;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BuFYTpwX6tzSMy3Rmili8jdMOs90U8pjPI/GfqN4mQE=;
	b=RCc276z0d5dQ174P8ZvPbV5LX2Bv7Y6s2uFkj7YnqnQmbW2Olr3HDyenIYRuyiX0KTQm3P
	VS7luiCpfSWA7tBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797083816; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BuFYTpwX6tzSMy3Rmili8jdMOs90U8pjPI/GfqN4mQE=;
	b=hskEmuJkVmxD1IgauDPrNI1llCzAEh4Ueol+MR3dJabkZv4Xp8nyi81jjTlzw5n/gm4A0G
	7zQsyXUuOIRbgAlK+qqwrisPm1deBfgAba3UjwPAYiew4N7bEV28Md7bnf0yQ4H1erfLfQ
	ebmZbqPmJLPU5IiXPcPDR3qjnpivQxs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797083816;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BuFYTpwX6tzSMy3Rmili8jdMOs90U8pjPI/GfqN4mQE=;
	b=RCc276z0d5dQ174P8ZvPbV5LX2Bv7Y6s2uFkj7YnqnQmbW2Olr3HDyenIYRuyiX0KTQm3P
	VS7luiCpfSWA7tBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 968C2134B1;
	Sat, 12 Dec 2026 13:56:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id J1JGGqdSHWtyMgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 13:56:55 +0000
Date: Sat, 12 Dec 2026 14:56:55 +0100
Message-ID: <87ik0ywqjc.wl-tiwai@suse.de>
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
Subject: Re: [PATCH v35 03/16] ALSA: pcm: add an optional reset operation under the stream lock
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-3-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
	<20261212-fix-virtio-snd-recovery-final-v35-3-01f61ec0cdbd@gmail.com>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Sat, 12 Dec 2026 14:42:12 +0100,
Joonho Lee via B4 Relay wrote:
> 
> From: Joonho Lee <mynameisjune111@gmail.com>
> 
> A driver may need to synchronize private capture accounting with the
> common RESET pointer observation and the core's position rebase.
> 
> Add an optional reset operation called under the member's stream lock.
> Expose snd_pcm_lib_reset() so the callback can retain common pointer and
> time handling. On zero return the core completes that member's rebase
> before unlocking it. Drivers without the callback retain the ioctl path.
> The operation is also used after a successful prepare.
> 
> Zero permits the position rebase; it does not promise XRUN recovery. A
> negative return skips the core rebase, so a callback returning an error
> must leave coherent pointer state even after partial work.
> 
> Linked RESET and prepare stop at the first error without rollback.
> Earlier callback members may already have completed. Legacy members keep
> the existing post_action policy. Applications must recover the group
> after partial failure before relying on shared positions.
> 
> This adds an internal kernel operation and no userspace ioctl or layout.
> Out-of-tree modules using snd_pcm_ops need to be rebuilt.
> 
> Rebase appl_ptr once under the stream lock in the reset path.
> Keep explicit RESET playback silence processing and
> leave prepare-time filling to the normal START path, preserving samples
> written and rewound after prepare.
> 
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

I don't want to introduce yet another ops for this exceptional case.
This kind of changes is a typical suggestion by AI, too.

The situation about RESET was discussed in another thread, and I
believe we can work around it rather modifying the ioctl ops, instead:
  https://lore.kernel.org/all/99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com/


thanks,

Takashi
